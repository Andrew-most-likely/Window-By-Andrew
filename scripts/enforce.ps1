param([ValidateSet('machine','user')][string]$Mode)
# Re-applies privacy settings. Logs only when it had to correct something.
$log = 'C:\PrivacyBackup\enforce.log'
function Log($m){ Add-Content -Path $log -Value ("{0}  [{1}] {2}" -f (Get-Date -Format s), $Mode, $m) }

$hklm = @(
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo','DisabledByGroupPolicy',1),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','AllowTelemetry',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','DoNotShowFeedbackNotifications',1),
 @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection','AllowTelemetry',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\System','EnableActivityFeed',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\System','PublishUserActivities',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\System','UploadUserActivities',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\System','AllowCrossDeviceClipboard',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search','AllowCloudSearch',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search','ConnectedSearchUseWeb',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search','DisableWebSearch',1),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization','DODownloadMode',0),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent','DisableWindowsConsumerFeatures',1),
 @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent','DisableSoftLanding',1),
 @('HKLM:\SOFTWARE\Microsoft\Windows\Windows Error Reporting','Disabled',1),
 @('HKLM:\SOFTWARE\Policies\Microsoft\SQMClient\Windows','CEIPEnable',0)
)
$hkcu = @(
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo','Enabled',0),
 @('HKCU:\Control Panel\International\User Profile','HttpAcceptLanguageOptOut',1),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced','Start_TrackProgs',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced','Start_IrisRecommendations',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced','ShowSyncProviderNotifications',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager','SubscribedContent-338393Enabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager','SubscribedContent-353694Enabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager','SubscribedContent-353696Enabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager','SubscribedContent-338387Enabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager','SubscribedContent-310093Enabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager','SubscribedContent-338389Enabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager','RotatingLockScreenOverlayEnabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy','TailoredExperiencesWithDiagnosticDataEnabled',0),
 @('HKCU:\Software\Microsoft\Input\TIPC','Enabled',0),
 @('HKCU:\Software\Microsoft\InputPersonalization','RestrictImplicitInkCollection',1),
 @('HKCU:\Software\Microsoft\InputPersonalization','RestrictImplicitTextCollection',1),
 @('HKCU:\Software\Microsoft\Siuf\Rules','NumberOfSIUFInPeriod',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\SearchSettings','IsMSACloudSearchEnabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\SearchSettings','IsAADCloudSearchEnabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\SearchSettings','IsDeviceSearchHistoryEnabled',0),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\SearchSettings','IsDynamicSearchBoxEnabled',0),
 @('HKCU:\Software\Policies\Microsoft\Windows\Explorer','DisableSearchBoxSuggestions',1),
 @('HKCU:\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement','ScoobeSystemSettingEnabled',0)
)

function Enforce($list){
  foreach($i in $list){
    $cur = $null
    try { $cur = (Get-ItemProperty -Path $i[0] -Name $i[1] -ErrorAction Stop).($i[1]) } catch {}
    if("$cur" -ne "$($i[2])"){
      try {
        if(-not (Test-Path $i[0])){ New-Item -Path $i[0] -Force | Out-Null }
        New-ItemProperty -Path $i[0] -Name $i[1] -Value $i[2] -PropertyType DWord -Force | Out-Null
        Log "fixed $($i[0])\$($i[1]) was '$(if($null -eq $cur){'<missing>'}else{$cur})' -> $($i[2])"
      } catch { Log "FAILED $($i[0])\$($i[1]): $($_.Exception.Message)" }
    }
  }
}

$hkcu += ,@('HKCU:\Software\Microsoft\Windows\CurrentVersion\Search','BingSearchEnabled',0)
$hkcu += ,@('HKCU:\Software\Microsoft\Windows\CurrentVersion\Search','CortanaConsent',0)

if($Mode -eq 'user'){
  Enforce $hkcu
  # App permissions -> Deny (string values). Location/camera/microphone intentionally untouched.
  foreach($c in 'appDiagnostics','userAccountInformation','contacts','appointments','email','activity','broadFileSystemAccess'){
    $p = "HKCU:\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\$c"
    $cur = $null; try { $cur = (Get-ItemProperty -Path $p -Name Value -ErrorAction Stop).Value } catch {}
    if($cur -ne 'Deny'){
      try { if(-not (Test-Path $p)){ New-Item -Path $p -Force | Out-Null }; Set-ItemProperty -Path $p -Name Value -Value 'Deny' -Type String -ErrorAction Stop; Log "permission $c was '$cur' -> Deny" } catch { Log "FAILED permission ${c}: $($_.Exception.Message)" }
    }
  }
  exit
}

# --- Extra telemetry policies (machine) ---
Enforce @(
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','DisableOneSettingsDownloads',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','LimitDiagnosticLogCollection',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','LimitDumpCollection',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','AllowDeviceNameInTelemetry',0)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','DisableTelemetryOptInChangeNotification',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','LimitEnhancedDiagnosticDataWindowsAnalytics',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppCompat','DisableInventory',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppCompat','AITEnable',0)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppCompat','DisableUAR',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\MRT','DontReportInfectionInformation',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync','DisableSettingSync',2)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync','DisableSettingSyncUserOverride',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\TabletPC','PreventHandwritingDataSharing',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports','PreventHandwritingErrorReports',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Printers','DisableWebPnPDownload',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\OneDrive','DisableFileSyncNGSC',1)
 ,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows\System','EnableCdp',0)
)
foreach($s in 'InventorySvc','MapsBroker','CDPSvc'){
  $sv = Get-CimInstance Win32_Service -Filter "Name='$s'"
  if($sv){
    if($sv.StartMode -ne 'Disabled'){ Set-Service $s -StartupType Disabled; Log "service $s startup -> Disabled" }
    if($sv.State -eq 'Running'){ Stop-Service $s -Force -ErrorAction SilentlyContinue; Log "service $s stopped" }
  }
}
Get-ScheduledTask | Where-Object { $_.State -ne 'Disabled' -and ( $_.TaskPath -like '\Microsoft\Windows\Flighting\*' -or $_.TaskPath -like '\Microsoft\Windows\DeviceDirectoryClient\*' -or $_.TaskPath -like '\Microsoft\Windows\Windows Error Reporting\*' -or $_.TaskPath -like '\Microsoft\Windows\WindowsAI\*' -or $_.TaskPath -like '\Microsoft\Windows\PushToInstall\*' -or $_.TaskPath -like '\Microsoft\Windows\Maps\*' -or $_.TaskPath -like '\Microsoft\Windows\Work Folders\*' -or ($_.TaskPath -like '\Microsoft\Windows\Application Experience\*' -and $_.TaskName -eq 'MareBackup') ) } | ForEach-Object {
  $tp = $_.TaskPath; $tn = $_.TaskName
  try { Disable-ScheduledTask -TaskPath $tp -TaskName $tn -ErrorAction Stop | Out-Null; Log "task $tn -> Disabled" } catch { Log "FAILED task ${tn}: $($_.Exception.Message)" }
}

Enforce $hklm
foreach($s in 'DiagTrack','dmwappushservice'){
  $sv = Get-CimInstance Win32_Service -Filter "Name='$s'"
  if($sv){
    if($sv.StartMode -ne 'Disabled'){ Set-Service $s -StartupType Disabled; Log "service $s startup -> Disabled" }
    if($sv.State -eq 'Running'){ Stop-Service $s -Force -ErrorAction SilentlyContinue; Log "service $s stopped" }
  }
}
$tasks = @(
 @('\Microsoft\Windows\Application Experience\','Microsoft Compatibility Appraiser'),
 @('\Microsoft\Windows\Application Experience\','ProgramDataUpdater'),
 @('\Microsoft\Windows\Customer Experience Improvement Program\','Consolidator'),
 @('\Microsoft\Windows\Customer Experience Improvement Program\','UsbCeip'),
 @('\Microsoft\Windows\Autochk\','Proxy'),
 @('\Microsoft\Windows\DiskDiagnostic\','Microsoft-Windows-DiskDiagnosticDataCollector'),
 @('\Microsoft\Windows\Feedback\Siuf\','DmClient'),
 @('\Microsoft\Windows\Feedback\Siuf\','DmClientOnScenarioDownload')
)
foreach($t in $tasks){
  $x = Get-ScheduledTask -TaskPath $t[0] -TaskName $t[1] -ErrorAction SilentlyContinue
  if($x -and $x.State -ne 'Disabled'){ Disable-ScheduledTask -TaskPath $t[0] -TaskName $t[1] | Out-Null; Log "task $($t[1]) -> Disabled" }
}

# --- Security hardening ---
foreach($s in 'LanmanServer','Spooler'){
  $sv = Get-CimInstance Win32_Service -Filter "Name='$s'"
  if($sv){
    if($sv.StartMode -ne 'Disabled'){ Set-Service $s -StartupType Disabled; Log "service $s startup -> Disabled" }
    if($sv.State -eq 'Running'){ Stop-Service $s -Force -ErrorAction SilentlyContinue; Log "service $s stopped" }
  }
}
Enforce @(,@('HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient','EnableMulticast',0))
Get-CimInstance Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=true' | Where-Object { $_.TcpipNetbiosOptions -ne 2 } | ForEach-Object {
  Invoke-CimMethod -InputObject $_ -MethodName SetTcpipNetbios -Arguments @{TcpipNetbiosOptions=[uint32]2} | Out-Null
  Log "NetBIOS off on $($_.Description)"
}

# --- ASUS telemetry: only if setup ran with -Asus ---
if(Test-Path 'C:\PrivacyBackup\asus.flag'){
  foreach($s in 'ASUSSoftwareManager','ASUSSystemAnalysis','ASUSSystemDiagnosis','AsusAppService'){
    $sv = Get-CimInstance Win32_Service -Filter "Name='$s'"
    if($sv){
      if($sv.StartMode -ne 'Disabled'){ Set-Service $s -StartupType Disabled; Log "service $s startup -> Disabled" }
      if($sv.State -eq 'Running'){ Stop-Service $s -Force -ErrorAction SilentlyContinue; Log "service $s stopped" }
    }
  }
  Get-ScheduledTask -TaskPath '\' -ErrorAction SilentlyContinue | Where-Object { $_.State -ne 'Disabled' -and $_.TaskName -in 'ASUS Optimization 36D18D69AFC3','ASUS Update Checker 2.0','AsusSystemDiagnosis_DriverQuality' } | ForEach-Object {
    Disable-ScheduledTask -TaskPath $_.TaskPath -TaskName $_.TaskName | Out-Null; Log "task $($_.TaskName) -> Disabled"
  }
}
# --- SoftLanding (Windows suggestion tasks) ---
Get-ScheduledTask | Where-Object { $_.State -ne 'Disabled' -and $_.TaskPath -like '\SoftLanding\*' } | ForEach-Object {
  Disable-ScheduledTask -TaskPath $_.TaskPath -TaskName $_.TaskName | Out-Null; Log "task $($_.TaskName) -> Disabled"
}
# --- lockdown extras: Chrome/VS Code policies, DNS, firewall, hosts, Defender cloud ---
if(Test-Path 'C:\PrivacyBackup\lockdown.ps1'){ & 'C:\PrivacyBackup\lockdown.ps1' | Out-Null }

