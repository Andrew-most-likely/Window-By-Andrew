# lockdown.ps1 - extends enforce.ps1 (machine mode). Idempotent.
$log = 'C:\PrivacyBackup\lockdown.log'
$verbose = ($env:LOCKDOWN_VERBOSE -eq '1')
function L($m){ $l = "{0}  {1}" -f (Get-Date -Format s), $m; Add-Content -Path $log -Value $l; Write-Output $l }
function Step($n,[scriptblock]$sb){
  try { & $sb | Out-Null; if($verbose){ L "OK    $n" } } catch { L "FAIL  $n :: $($_.Exception.Message)" }
}
function SetReg($p,$n,$v,$t='DWord'){
  if(-not (Test-Path $p)){ New-Item -Path $p -Force | Out-Null }
  $cur = $null; try { $cur = (Get-ItemProperty -Path $p -Name $n -ErrorAction Stop).$n } catch {}
  if("$cur" -ne "$v"){ New-ItemProperty -Path $p -Name $n -Value $v -PropertyType $t -Force | Out-Null; if($verbose){ L "      set $p\$n = $v" } }
}
function DisableSvc($s){
  $sv = Get-CimInstance Win32_Service -Filter "Name='$s'"
  if($sv){
    if($sv.StartMode -ne 'Disabled'){ Set-Service $s -StartupType Disabled; L "service $s -> Disabled" }
    if($sv.State -eq 'Running'){ Stop-Service $s -Force -ErrorAction SilentlyContinue; L "service $s stopped" }
  }
}
function DisableTask($path,$name){
  Get-ScheduledTask -TaskPath $path -ErrorAction SilentlyContinue | Where-Object { $_.TaskName -like $name -and $_.State -ne 'Disabled' } | ForEach-Object {
    Disable-ScheduledTask -TaskPath $_.TaskPath -TaskName $_.TaskName -ErrorAction Stop | Out-Null; L "task disabled: $($_.TaskPath)$($_.TaskName)"
  }
}

# ---------------- Chrome (policies; keeps existing AI-feature policies) ----------------
Step 'Chrome policies' {
  $k = 'HKLM:\SOFTWARE\Policies\Google\Chrome'
  $d = [ordered]@{
    MetricsReportingEnabled=0; UrlKeyedAnonymizedDataCollectionEnabled=0; FeedbackSurveysEnabled=0
    SafeBrowsingExtendedReportingEnabled=0; SyncDisabled=1; BrowserSignin=0
    DefaultGeolocationSetting=2; ChromeVariations=2; DomainReliabilityAllowed=0
    SpellCheckServiceEnabled=0; BackgroundModeEnabled=0
    PrivacySandboxPromptEnabled=0; PrivacySandboxAdMeasurementEnabled=0
    PrivacySandboxAdTopicsEnabled=0; PrivacySandboxSiteEnabledAdsEnabled=0
  }
  foreach($e in $d.GetEnumerator()){ SetReg $k $e.Key $e.Value }
  SetReg $k 'DnsOverHttpsMode' 'secure' 'String'
  SetReg $k 'DnsOverHttpsTemplates' 'https://base.dns.mullvad.net/dns-query' 'String'
}

# ---------------- Windows: location, NCSI, DNS client ----------------
Step 'Windows location policy' {
  $k = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors'
  SetReg $k 'DisableLocation' 1; SetReg $k 'DisableLocationScripting' 1; SetReg $k 'DisableWindowsLocationProvider' 1
}
Step 'NCSI active probe off' { SetReg 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator' 'NoActiveProbe' 1 }
Step 'Disable smart multi-homed DNS' { SetReg 'HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient' 'DisableSmartNameResolution' 1 }

# ---------------- Windows: services / tasks / autologger ----------------
Step 'Services' { foreach($s in 'lfsvc','edgeupdate','edgeupdatem'){ DisableSvc $s } }
Step 'CDPUserSvc template disabled' {
  $k = 'HKLM:\SYSTEM\CurrentControlSet\Services\CDPUserSvc'
  if((Get-ItemProperty $k -ErrorAction Stop).Start -ne 4){ Set-ItemProperty $k -Name Start -Value 4 -ErrorAction Stop; L 'CDPUserSvc Start -> 4 (takes effect after reboot)' }
}
Step 'Diagtrack-Listener autologger off' {
  $k = 'HKLM:\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Diagtrack-Listener'
  if((Test-Path $k) -and ((Get-ItemProperty $k).Start -ne 0)){ Set-ItemProperty $k -Name Start -Value 0 -ErrorAction Stop; L 'Diagtrack-Listener autologger Start -> 0' }
}
Step 'Telemetry-ish scheduled tasks' {
  DisableTask '\Microsoft\Windows\Sustainability\' '*'
  DisableTask '\Microsoft\Windows\Device Information\' '*'
  foreach($n in 'RecommendedTroubleshootingScanner','Scheduled','UnexpectedCodepath'){ DisableTask '\Microsoft\Windows\Diagnosis\' $n }
  DisableTask '\Microsoft\Windows\PerformanceTrace\' 'ShowFeedbackToast'
  DisableTask '\Microsoft\Windows\Application Experience\' 'PcaPatchDbTask'
}

# ---------------- Defender cloud off ----------------
Step 'Defender cloud / sample submission off' {
  Set-MpPreference -MAPSReporting Disabled -SubmitSamplesConsent NeverSend -ErrorAction Stop
  $p = Get-MpPreference
  if($p.MAPSReporting -ne 0 -or $p.SubmitSamplesConsent -ne 2){ throw "not applied (Tamper Protection?) MAPS=$($p.MAPSReporting) Samples=$($p.SubmitSamplesConsent)" }
}

# ---------------- hosts: telemetry / location / Edge-update domains ----------------
Step 'hosts file blocks' {
  $h = "$env:windir\System32\drivers\etc\hosts"; $m = '# --- PrivacyLockdown ---'
  # Defender flags hosts edits as SettingsModifier:Win32/PossibleHostsFileHijack (ID 14994); allowed via Add-MpPreference -ThreatIDDefaultAction_Ids 14994 (Allow).
  if((Get-Content $h -Raw) -notmatch [regex]::Escape($m)){
    $dom = @(
     'vortex.data.microsoft.com','vortex-win.data.microsoft.com','v10.vortex-win.data.microsoft.com','eu.vortex-win.data.microsoft.com','us.vortex-win.data.microsoft.com',
     'telecommand.telemetry.microsoft.com','telecommand.telemetry.microsoft.com.nsatc.net','oca.telemetry.microsoft.com','oca.microsoft.com',
     'sqm.telemetry.microsoft.com','sqm.microsoft.com','sqm.df.telemetry.microsoft.com','watson.telemetry.microsoft.com','watson.microsoft.com','watson.live.com',
     'df.telemetry.microsoft.com','reports.wes.df.telemetry.microsoft.com','services.wes.df.telemetry.microsoft.com','telemetry.microsoft.com',
     'settings-win.data.microsoft.com','v10.events.data.microsoft.com','v20.events.data.microsoft.com','self.events.data.microsoft.com','browser.events.data.msn.com',
     'redir.metaservices.microsoft.com','choice.microsoft.com','diagnostics.support.microsoft.com','statsfe2.ws.microsoft.com',
     'inference.location.live.net','location-inference-westus.cloudapp.net',
     'mobile.events.data.microsoft.com','dc.services.visualstudio.com',
     'msedge.api.cdp.microsoft.com','config.edge.skype.com'
    )
    $txt = "`r`n$m`r`n" + (($dom | ForEach-Object { "0.0.0.0 $_" }) -join "`r`n") + "`r`n# --- /PrivacyLockdown ---`r`n"
    Add-Content -Path $h -Value $txt -Encoding ASCII
    ipconfig /flushdns | Out-Null; L "hosts: added $($dom.Count) blocked domains"
  }
}

# ---------------- DNS -> Mullvad (DoH, no plaintext fallback) ----------------
Step 'DNS forced to Mullvad DoH' {
  $want = '194.242.2.4','194.242.2.2'; $ifs = @(Get-NetAdapter -Physical | ForEach-Object Name)
  $cur = Get-DnsClientServerAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -in $ifs }
  if(@($cur | Where-Object { ($_.ServerAddresses -join ',') -ne ($want -join ',') }).Count -eq 0){ return }
  $a = @((Resolve-DnsName base.dns.mullvad.net -Type A -DnsOnly -ErrorAction Stop).IPAddress)
  $b = @((Resolve-DnsName dns.mullvad.net -Type A -DnsOnly -ErrorAction Stop).IPAddress)
  if(($a -notcontains '194.242.2.4') -or ($b -notcontains '194.242.2.2')){ throw "Mullvad IP verification failed (base=$a plain=$b); DNS left unchanged" }
  $tcp = New-Object Net.Sockets.TcpClient
  try { if(-not $tcp.ConnectAsync('194.242.2.4',443).Wait(5000)){ throw 'cannot reach 194.242.2.4:443; DNS left unchanged' } } finally { $tcp.Dispose() }
  foreach($p in @(@('194.242.2.4','https://base.dns.mullvad.net/dns-query'),@('194.242.2.2','https://dns.mullvad.net/dns-query'))){
    if(Get-DnsClientDohServerAddress -ServerAddress $p[0] -ErrorAction SilentlyContinue){ Set-DnsClientDohServerAddress -ServerAddress $p[0] -DohTemplate $p[1] -AllowFallbackToUdp $false -AutoUpgrade $true }
    else { Add-DnsClientDohServerAddress -ServerAddress $p[0] -DohTemplate $p[1] -AllowFallbackToUdp $false -AutoUpgrade $true }
  }
  foreach($i in $ifs){ Set-DnsClientServerAddress -InterfaceAlias $i -ServerAddresses $want }
  Clear-DnsClientCache
  L "DNS set on $($ifs -join ', ') -> $($want -join ', ') (DoH, no UDP fallback)"
}

# ---------------- Firewall ----------------
Step 'Firewall block rules + logging' {
  Set-NetFirewallProfile -Profile Domain,Private,Public -LogBlocked True -LogMaxSizeKilobytes 8192
  $g = 'PrivacyLockdown'
  if(@(Get-NetFirewallRule -Group $g -ErrorAction SilentlyContinue).Count -gt 0){ return }
  $sys = "$env:windir\System32"
  $progs = @("$sys\CompatTelRunner.exe","$sys\DeviceCensus.exe","$sys\DiagnosticsHub.StandardCollector.Service.exe","$sys\wsqmcons.exe",
    'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe','C:\Program Files (x86)\Microsoft\Edge\Application\msedge_proxy.exe',
    'C:\Program Files (x86)\Microsoft\EdgeUpdate\MicrosoftEdgeUpdate.exe',
    "$env:SystemDrive\Users\DAILYUSER\AppData\Local\Microsoft\EdgeUpdate\MicrosoftEdgeUpdate.exe")
  foreach($p in $progs){ New-NetFirewallRule -DisplayName "PL block $(Split-Path $p -Leaf) [$((Split-Path (Split-Path $p -Parent) -Leaf))]" -Group $g -Direction Outbound -Action Block -Program $p -Profile Any | Out-Null }
  foreach($s in 'DiagTrack','dmwappushservice','lfsvc','edgeupdate','edgeupdatem'){ New-NetFirewallRule -DisplayName "PL block service $s" -Group $g -Direction Outbound -Action Block -Service $s -Profile Any | Out-Null }
  foreach($pr in 'TCP','UDP'){
    New-NetFirewallRule -DisplayName "PL block plain DNS $pr v4 (except Mullvad tunnel DNS)" -Group $g -Direction Outbound -Action Block -Protocol $pr -RemotePort 53 -RemoteAddress '0.0.0.0-10.64.0.0','10.64.0.2-255.255.255.255' -Profile Any | Out-Null
    try { New-NetFirewallRule -DisplayName "PL block plain DNS $pr v6" -Group $g -Direction Outbound -Action Block -Protocol $pr -RemotePort 53 -RemoteAddress '::/0' -Profile Any | Out-Null } catch { L "WARN v6 DNS rule $pr : $($_.Exception.Message)" }
    New-NetFirewallRule -DisplayName "PL block DNS-over-TLS $pr 853" -Group $g -Direction Outbound -Action Block -Protocol $pr -RemotePort 853 -Profile Any | Out-Null
  }
  L "firewall: $(@(Get-NetFirewallRule -Group $g).Count) rules created (group $g)"
}
