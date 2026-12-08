# OPTIONAL, ASUS laptops only. Run by setup.ps1 -Asus (admin).
param([switch]$RemoveHotkeys)
$ErrorActionPreference = 'Continue'
function Block($exe) {
  $path = (Get-ChildItem C:\Windows\System32\DriverStore\FileRepository -Recurse -Filter $exe -ErrorAction SilentlyContinue | Sort-Object LastWriteTime | Select-Object -Last 1).FullName
  if (-not $path) { Write-Host "   not on this PC: $exe"; return }
  Get-NetFirewallRule -DisplayName "PL block $exe" -ErrorAction SilentlyContinue | Remove-NetFirewallRule
  New-NetFirewallRule -DisplayName "PL block $exe" -Direction Outbound -Action Block -Profile Any -Program $path | Out-Null
}

# telemetry and update helpers (enforce.ps1 keeps these off while the marker file exists)
foreach ($s in 'AsusAppService', 'ASUSSoftwareManager', 'ASUSSystemAnalysis', 'ASUSSystemDiagnosis') {
  if (Get-Service $s -ErrorAction SilentlyContinue) { Stop-Service $s -Force -ErrorAction SilentlyContinue; Set-Service $s -StartupType Disabled }
}
foreach ($t in 'ASUS Optimization 36D18D69AFC3', 'ASUS Update Checker 2.0', 'AsusSystemDiagnosis_DriverQuality') {
  Disable-ScheduledTask -TaskPath '\' -TaskName $t -ErrorAction SilentlyContinue | Out-Null
}
Block 'AsusInputlocaleMonitor.exe'
Block 'AsusNumPadService.exe'
Get-AppxPackage -AllUsers -Name 'B9ECED6F.ASUSPCAssistant' | Remove-AppxPackage -AllUsers
Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq 'B9ECED6F.ASUSPCAssistant' | ForEach-Object { Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName | Out-Null }

# only with -MaxLockdown: hotkey services (this can break keyboard backlight keys)
if ($RemoveHotkeys) {
  foreach ($s in 'ASUSOptimization', 'ASUSSwitch') { if (Get-Service $s -ErrorAction SilentlyContinue) { sc.exe delete $s | Out-Null } }
}

New-Item -ItemType Directory -Force 'C:\Program Files\PCTools' | Out-Null
Copy-Item "$PSScriptRoot\kbd-backlight.ps1" 'C:\Program Files\PCTools' -Force
if (Test-Path 'C:\PrivacyBackup') { Set-Content 'C:\PrivacyBackup\asus.flag' 'enforce.ps1 keeps ASUS services off while this file exists.' }