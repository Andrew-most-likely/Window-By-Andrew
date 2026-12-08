#Requires -RunAsAdministrator
<#
  Sets up a new Windows 11 PC. Run as admin: double-click run-setup.cmd.
  Asks for one thing: a password for the daily account. Nothing is signed in.

  -DryRun       Show the steps. Change nothing.
  -AutoRestart  Restart 60 seconds after finishing. install.ps1 uses this.
  -MaxLockdown  Also: SmartScreen off, clock sync off, block activation services,
                screen never off, and with -Asus delete hotkey services. Weakens security.
  -Asus         Optional hardware extras for ASUS laptops.
  -Intel        Optional hardware extras for Intel hardware.
  -Audio        Optional hardware extras for Realtek / Dolby audio.
  -KeepStore    Do not remove the Microsoft Store.
  -TimeZone     Optional Windows time zone ID, e.g. 'UTC'.
  -Force        Run even if this PC already has the lockdown installed.
  -DailyUser    Name of the standard account. Default: daily.
#>
[CmdletBinding()]
param(
  [switch]$DryRun,
  [switch]$AutoRestart,
  [switch]$MaxLockdown,
  [switch]$KeepStore,
  [switch]$Asus,
  [switch]$Intel,
  [switch]$Audio,
  [string]$DailyUser = 'daily',
  [string]$TimeZone,
  [switch]$Force
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Win      = Join-Path $PSScriptRoot 'scripts'
$Soft     = Join-Path $PSScriptRoot 'config'
$TaskDir  = Join-Path $PSScriptRoot 'tasks'
$Stage    = 'C:\ProgramData\PCSetup'
$Tools    = 'C:\Program Files\PCTools'
$LockDir  = 'C:\PrivacyBackup'
$Log      = Join-Path $env:TEMP 'pc-setup.log'
$Failed   = New-Object System.Collections.ArrayList
$AdminSid = '*S-1-5-32-544'; $SystemSid = '*S-1-5-18'; $UsersSid = '*S-1-5-32-545'
$Me       = [Security.Principal.WindowsIdentity]::GetCurrent().Name.Split('\')[-1]

# ---------- checks ----------
$need = @(
  "$Win\registry-machine.ps1", "$Win\registry-user.ps1", "$Win\services-tasks.ps1",
  "$Win\firewall.ps1", "$Win\enforce.ps1", "$Win\lockdown.ps1", "$Win\update-on.ps1", "$Win\update-off.ps1",
  "$TaskDir\PrivacyEnforce-Machine.xml", "$TaskDir\PrivacyEnforce-User.xml",
  "$Win\user-setup.ps1", "$Soft\apps.json", "$Soft\remove-apps.txt")
$missing = @($need | Where-Object { -not (Test-Path $_) })
if ($missing) { throw "Missing files:`n$($missing -join "`n")" }
if (-not $DryRun) {
  if ((Test-Path "$LockDir\enforce.ps1") -and -not $Force) { throw 'This PC already has the setup. Use -Force to run again. (-DryRun is safe.)' }
  if ($Me -eq $DailyUser) { throw "Run from the admin account, not '$DailyUser'." }
  if (-not (Get-Command winget -ErrorAction SilentlyContinue)) { Add-AppxPackage -RegisterByFamilyName -MainPackage Microsoft.DesktopAppInstaller_8wekyb3d8bbwe -ErrorAction SilentlyContinue }
  if (-not (Get-Command winget -ErrorAction SilentlyContinue)) { throw 'winget not found. Update "App Installer", then run again.' }
  $DailyPassword = $null
  if (-not (Get-LocalUser -Name $DailyUser -ErrorAction SilentlyContinue)) {
    $DailyPassword = Read-Host "New password for '$DailyUser'" -AsSecureString
    if ($DailyPassword.Length -eq 0) { throw 'Password cannot be empty.' }
  }
  Start-Transcript -Path $Log -Append | Out-Null
}

function Step([string]$Name, [scriptblock]$Do) {
  Write-Host "`n== $Name" -ForegroundColor Cyan
  if ($DryRun) { return }
  try { & $Do } catch { Write-Host "   FAILED: $($_.Exception.Message)" -ForegroundColor Red; [void]$Failed.Add("$Name : $($_.Exception.Message)") }
}
# one item inside a step: note the failure, keep going
function Try-Item([string]$What, [scriptblock]$Do) {
  try { & $Do } catch { Write-Host "   skip: $What ($($_.Exception.Message))" -ForegroundColor DarkYellow; [void]$Failed.Add("$What : $($_.Exception.Message)") }
}
function Install-App([string]$Id, [switch]$Machine) {
  $a = @('install', '--id', $Id, '-e', '--silent', '--accept-package-agreements', '--accept-source-agreements', '--disable-interactivity')
  if ($Machine) { & winget @a --scope machine; if ($LASTEXITCODE -eq 0) { return } }
  & winget @a
  # -1978335189 / -1978335135 = already installed
  if ($LASTEXITCODE -notin 0, -1978335189, -1978335135) { throw "winget exit $LASTEXITCODE" }
}

# ---------- lists read from scripts and config ----------
$wingetIds = (Get-Content "$Soft\apps.json" -Raw | ConvertFrom-Json).Sources[0].Packages.PackageIdentifier
$sharedCli = 'Microsoft.PowerShell', 'Microsoft.WindowsTerminal', 'JanDeDobbeleer.OhMyPosh', 'ajeetdsouza.zoxide',
             'eza-community.eza', 'sharkdp.bat', 'sharkdp.fd', 'BurntSushi.ripgrep.MSVC', 'uutils.coreutils'

$machineReg = Get-Content "$Win\registry-machine.ps1" | Where-Object { $_ -like 'reg add *' }
if (-not $MaxLockdown) {
  $machineReg = $machineReg | Where-Object { $_ -notmatch "SmartScreenEnabled|Defender Security Center|webthreatdefusersvc" }
}
$userReg = Get-Content "$Win\registry-user.ps1" | Where-Object { $_ -like 'reg add *' }
if (-not $MaxLockdown) { $userReg = $userReg | Where-Object { $_ -notmatch 'EnableWebContentEvaluation' } }

$svcText  = Get-Content "$Win\services-tasks.ps1"
$services = $svcText | ForEach-Object { if ($_ -match "Set-Service '([^']+)' -StartupType Disabled") { $Matches[1] } }
if (-not $MaxLockdown) { $services = $services | Where-Object { $_ -notin 'W32Time', 'webthreatdefsvc', 'tzautoupdate' } }
$taskOff  = $svcText | Where-Object { $_ -like 'Disable-ScheduledTask*' -and $_ -notmatch 'SoftLanding' }

$fwLines = Get-Content "$Win\firewall.ps1" | Where-Object { $_ -match '^(New-NetFirewallRule|Set-NetFirewallProfile)' }
if (-not $MaxLockdown) { $fwLines = $fwLines | Where-Object { $_ -notmatch "service (sppsvc|ClipSVC|LicenseManager)'" } }

$appx = Get-Content "$Soft\remove-apps.txt" | Where-Object { $_ } | ForEach-Object { $_.Split('_')[0] } |
        Where-Object { $_ -notin 'Microsoft.ScreenSketch', 'Microsoft.MicrosoftEdge.Stable' }
if ($KeepStore) { $appx = $appx | Where-Object { $_ -ne 'Microsoft.WindowsStore' } }

Write-Host ("Loaded: {0} apps, {1} machine reg, {2} user reg, {3} services, {4} tasks, {5} firewall lines, {6} built-in apps to remove" -f `
  ($wingetIds.Count + $sharedCli.Count), $machineReg.Count, $userReg.Count, $services.Count, $taskOff.Count, $fwLines.Count, $appx.Count)

# ====================== downloads and installs (before any blocking) ======================
Step '1. Restore point' {
  Enable-ComputerRestore -Drive "$env:SystemDrive\"
  Checkpoint-Computer -Description 'before PC setup' -RestorePointType MODIFY_SETTINGS
}

Step "2. Accounts ($Me = admin, $DailyUser = standard)" {
  Set-LocalUser -Name $Me -PasswordNeverExpires $true
  if (-not (Get-LocalUser -Name $DailyUser -ErrorAction SilentlyContinue)) {
    New-LocalUser -Name $DailyUser -Password $DailyPassword -PasswordNeverExpires | Out-Null
  }
  if (-not (Get-LocalGroupMember -SID 'S-1-5-32-545' | Where-Object Name -like "*\$DailyUser")) {
    Add-LocalGroupMember -SID 'S-1-5-32-545' -Member $DailyUser
  }
  Set-ExecutionPolicy RemoteSigned -Scope LocalMachine -Force
}

Step '3. Apps (winget)' {
  Try-Item 'VC++ x64' { Install-App 'Microsoft.VCRedist.2015+.x64' }
  Try-Item 'VC++ x86' { Install-App 'Microsoft.VCRedist.2015+.x86' }
  foreach ($id in $wingetIds) { Try-Item $id { Install-App $id } }
  foreach ($id in $sharedCli) { Try-Item $id { Install-App $id -Machine } }
}

Step '4. Windows features (WSL, VM platform)' {
  Enable-WindowsOptionalFeature -Online -FeatureName 'Microsoft-Windows-Subsystem-Linux', 'VirtualMachinePlatform' -All -NoRestart | Out-Null
}

Step '5. Admin terminal (scoop, modules, font)' {
  if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
    powershell.exe -NoProfile -ExecutionPolicy Bypass -Command 'iex "& {$(irm get.scoop.sh)} -RunAsAdmin"'
    $env:Path += ";$HOME\scoop\shims"
  }
  Try-Item 'scoop git' { scoop install git }
  Try-Item 'bucket extras' { scoop bucket add extras }
  Try-Item 'bucket nerd-fonts' { scoop bucket add nerd-fonts }
  foreach ($p in '7zip', 'pwsh', 'windows-terminal', 'oh-my-posh', 'zoxide', 'eza', 'bat', 'fzf', 'uutils-coreutils', 'CascadiaCode-NF') {
    Try-Item "scoop $p" { scoop install $p }
  }
  # font for every user
  Get-ChildItem "$HOME\scoop\apps\CascadiaCode-NF\current" -Filter 'CaskaydiaCoveNerdFont-*.ttf' -ErrorAction SilentlyContinue | ForEach-Object {
    Copy-Item $_.FullName "$env:windir\Fonts" -Force
    New-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts' -Name "$($_.BaseName) (TrueType)" -Value $_.Name -PropertyType String -Force | Out-Null
  }
  Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force | Out-Null
  New-Item -ItemType Directory -Force "$Stage\Modules" | Out-Null
  Save-Module Terminal-Icons -Path "$Stage\Modules" -Force
  $docs = [Environment]::GetFolderPath('MyDocuments')
  New-Item -ItemType Directory -Force "$docs\PowerShell\Modules", "$docs\WindowsPowerShell", "$HOME\scoop\persist\windows-terminal\settings" | Out-Null
  Copy-Item "$Stage\Modules\*" "$docs\PowerShell\Modules" -Recurse -Force
  (Get-Content "$Soft\admin\pwsh7-profile.ps1") -replace '^Set-Alias coreutils .*', 'Set-Alias coreutils "$HOME\scoop\apps\uutils-coreutils\current\coreutils.exe"' |
    Set-Content "$docs\PowerShell\Microsoft.PowerShell_profile.ps1"
  Copy-Item "$Soft\admin\winps5-profile.ps1" "$docs\WindowsPowerShell\profile.ps1" -Force
  (Get-Content "$Soft\admin\windows-terminal-settings.json" -Raw).Replace('ADMINHOME', $HOME.Replace('\', '\\')) |
    Set-Content "$HOME\scoop\persist\windows-terminal\settings\settings.json"
}

Step '6. Claude Code and settings (admin)' {
  powershell.exe -NoProfile -ExecutionPolicy Bypass -Command 'irm https://claude.ai/install.ps1 | iex'
  New-Item -ItemType Directory -Force "$HOME\.claude" | Out-Null
  Copy-Item "$Soft\admin\claude-settings.json" "$HOME\.claude\settings.json" -Force
  $bin = "$HOME\.local\bin"; $p = [Environment]::GetEnvironmentVariable('Path', 'User')
  if ($p -notlike "*$bin*") { [Environment]::SetEnvironmentVariable('Path', "$p;$bin", 'User') }
}

Step "7. Files and first sign-in script for $DailyUser" {
  New-Item -ItemType Directory -Force $Stage | Out-Null
  icacls $Stage /inheritance:r /grant "${AdminSid}:(OI)(CI)F" "${SystemSid}:(OI)(CI)F" "${UsersSid}:(OI)(CI)RX" | Out-Null
  Copy-Item "$Soft\daily\*" $Stage -Recurse -Force
  Copy-Item "$Win\user-setup.ps1" $Stage -Force
  $userReg | Where-Object { $_ -notmatch 'Software\\Policies' } | Set-Content "$Stage\user-registry.ps1"

  # create the profile now, so admin-only user policies can be written to it
  Add-Type -Namespace Native -Name Profile -MemberDefinition '[DllImport("userenv.dll", CharSet=CharSet.Unicode)] public static extern int CreateProfile(string sid, string name, System.Text.StringBuilder path, uint size);'
  $sid = (Get-LocalUser -Name $DailyUser).SID.Value
  $sb = New-Object System.Text.StringBuilder 260
  [void][Native.Profile]::CreateProfile($sid, $DailyUser, $sb, 260)
  $profileDir = (Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList\$sid").ProfileImagePath

  reg load HKU\PCSetup "$profileDir\NTUSER.DAT" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "could not load $DailyUser's registry (sign $DailyUser out and run again)" }
  try {
    foreach ($line in ($userReg | Where-Object { $_ -match 'Software\\Policies' })) {
      Invoke-Expression ($line.Replace("'HKCU\", "'HKU\PCSetup\")) | Out-Null
    }
    reg add 'HKU\PCSetup\Software\Microsoft\Windows\CurrentVersion\RunOnce' /v PCSetup /t REG_SZ /d "powershell.exe -NoProfile -ExecutionPolicy Bypass -File $Stage\user-setup.ps1" /f | Out-Null
  } finally { [gc]::Collect(); Start-Sleep 1; reg unload HKU\PCSetup | Out-Null }
}

# ====================== system settings ======================
Step '8. Remove built-in apps' {
  $prov = Get-AppxProvisionedPackage -Online
  foreach ($n in $appx) {
    Try-Item "remove $n" {
      Get-AppxPackage -AllUsers -Name $n | Remove-AppxPackage -AllUsers
      $prov | Where-Object DisplayName -eq $n | ForEach-Object { Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName | Out-Null }
    }
  }
}

Step '9. Machine registry' {
  $ErrorActionPreference = 'Continue'
  foreach ($line in $machineReg) { Invoke-Expression $line | Out-Null; if ($LASTEXITCODE -ne 0) { [void]$Failed.Add("reg: $line") } }
  reg add 'HKLM\SYSTEM\CurrentControlSet\Services\Dnscache\Parameters' /v EnableMDNS /t REG_DWORD /d 0 /f | Out-Null
  reg add 'HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters' /v SMB1 /t REG_DWORD /d 0 /f | Out-Null
  reg add 'HKLM\SYSTEM\CurrentControlSet\Control\Remote Assistance' /v fAllowFullControl /t REG_DWORD /d 0 /f | Out-Null
}

Step '10. Services and scheduled tasks' {
  foreach ($s in $services) {
    if (Get-Service $s -ErrorAction SilentlyContinue) {
      Try-Item "service $s" { Stop-Service $s -Force -ErrorAction SilentlyContinue; Set-Service $s -StartupType Disabled }
    }
  }
  foreach ($line in $taskOff) { Invoke-Expression $line }
  Get-ScheduledTask -TaskPath '\SoftLanding\*' -ErrorAction SilentlyContinue | Disable-ScheduledTask -ErrorAction SilentlyContinue | Out-Null
}

Step '11. Mullvad settings' {
  $m = "$env:ProgramFiles\Mullvad VPN\resources\mullvad.exe"
  if (-not (Test-Path $m)) { throw 'Mullvad not installed' }
  foreach ($a in @(@('auto-connect', 'set', 'on'), @('lan', 'set', 'block'), @('tunnel', 'set', 'daita', 'on'),
                   @('tunnel', 'set', 'quantum-resistant', 'on'), @('tunnel', 'set', 'ipv6', 'off'))) {
    & $m @a; if ($LASTEXITCODE -ne 0) { [void]$Failed.Add("mullvad $($a -join ' ')") }
  }
}

Step '12. Privacy lockdown (scripts, hosts, DNS)' {
  New-Item -ItemType Directory -Force $LockDir | Out-Null
  icacls $LockDir /inheritance:r /grant "${AdminSid}:(OI)(CI)F" "${SystemSid}:(OI)(CI)F" "${UsersSid}:(OI)(CI)RX" | Out-Null
  Copy-Item "$Win\enforce.ps1" $LockDir -Force
  (Get-Content "$Win\lockdown.ps1" -Raw).Replace('\Users\DAILYUSER\', "\Users\$DailyUser\") | Set-Content "$LockDir\lockdown.ps1"
  Add-MpPreference -ThreatIDDefaultAction_Ids 14994 -ThreatIDDefaultAction_Actions Allow
  $hosts = "$env:windir\System32\drivers\etc\hosts"
  $extra = 'www.msftconnecttest.com', 'msftconnecttest.com', 'ipv6.msftconnecttest.com', 'www.msftncsi.com', 'dns.msftncsi.com', 'ipv6.msftncsi.com'
  $have = Get-Content $hosts -Raw
  foreach ($d in $extra) { if ($have -notmatch "(?m)^0\.0\.0\.0 $([regex]::Escape($d))\s*$") { Add-Content $hosts "0.0.0.0 $d" } }
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$LockDir\enforce.ps1" -Mode machine
}

Step '13. Firewall' {
  Get-NetFirewallRule -DisplayName 'PL *' -ErrorAction SilentlyContinue | Remove-NetFirewallRule
  foreach ($line in $fwLines) { Try-Item ($line -replace ".*-DisplayName '([^']+)'.*", 'firewall: $1') { Invoke-Expression $line } }
  foreach ($g in 'Network Discovery', 'Cast to Device functionality', 'Remote Assistance', 'Wireless Display', 'Delivery Optimization', 'AllJoyn Router') {
    Get-NetFirewallRule -DisplayGroup $g -ErrorAction SilentlyContinue | Where-Object Direction -eq Inbound | Disable-NetFirewallRule
  }
  netsh wlan set randomization enabled=yes interface="Wi-Fi" | Out-Null
}

# hardware-specific, off unless asked for. Runs after the firewall step so its rules are kept.
if ($Asus)  { Step 'Optional: ASUS extras'  { & "$Win\optional\asus.ps1" -RemoveHotkeys:$MaxLockdown } }
if ($Intel) { Step 'Optional: Intel extras' { & "$Win\optional\intel.ps1" } }
if ($Audio) { Step 'Optional: audio extras' { & "$Win\optional\audio.ps1" } }
Step '14. Hourly enforce tasks' {
  $sid = (Get-LocalUser -Name $DailyUser).SID.Value
  Register-ScheduledTask -TaskName 'PrivacyEnforce-Machine' -Xml (Get-Content "$TaskDir\PrivacyEnforce-Machine.xml" -Raw) -Force | Out-Null
  $x = Get-Content "$TaskDir\PrivacyEnforce-User.xml" -Raw
  $x = $x -replace '<UserId>S-1-5-[0-9-]+</UserId>', "<UserId>$sid</UserId>"
  $x = $x.Replace('PCNAME\DAILYUSER', "$env:COMPUTERNAME\$DailyUser")
  Register-ScheduledTask -TaskName 'PrivacyEnforce-User' -Xml $x -Force | Out-Null
}

Step '15. Own tools (admin-only folder)' {
  New-Item -ItemType Directory -Force $Tools | Out-Null
  Copy-Item "$Win\update-on.ps1", "$Win\update-off.ps1" $Tools -Force
}

Step '16. Power and time zone' {
  $screen = 10; if ($MaxLockdown) { $screen = 0 }
  powercfg /change standby-timeout-ac 0; powercfg /change standby-timeout-dc 0
  powercfg /change monitor-timeout-ac $screen; powercfg /change monitor-timeout-dc $screen
  powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 0
  powercfg /setdcvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 3
  powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION 3
  powercfg /setdcvalueindex SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION 3
  powercfg /setactive SCHEME_CURRENT
  if ($TimeZone) { Set-TimeZone -Id $TimeZone }
}

if ($DryRun) { Write-Host "`nDry run only. Nothing was changed." -ForegroundColor Green; return }

Write-Host "`n================ DONE ================" -ForegroundColor Green
if ($Failed.Count) { Write-Host "$($Failed.Count) items failed or were skipped:" -ForegroundColor Yellow; $Failed | ForEach-Object { Write-Host " - $_" } }
Write-Host "`nLog: $Log`nAfter the restart, sign in to '$DailyUser'. The rest finishes on its own."
Stop-Transcript | Out-Null
if ($AutoRestart) {
  shutdown.exe /r /t 60 /c "Setup restarts in 60 seconds. Then sign in to $DailyUser."
  Write-Host "`nRestarting in 60 seconds. To cancel: shutdown /a" -ForegroundColor Yellow
} else { Write-Host 'Restart to finish.' }
