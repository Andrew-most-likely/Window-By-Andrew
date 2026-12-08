# OPTIONAL, Intel hardware only. Run by setup.ps1 -Intel (admin).
$ErrorActionPreference = 'Continue'
function Block($exe) {
  $path = (Get-ChildItem C:\Windows\System32\DriverStore\FileRepository -Recurse -Filter $exe -ErrorAction SilentlyContinue | Sort-Object LastWriteTime | Select-Object -Last 1).FullName
  if (-not $path) { Write-Host "   not on this PC: $exe"; return }
  Get-NetFirewallRule -DisplayName "PL block $exe" -ErrorAction SilentlyContinue | Remove-NetFirewallRule
  New-NetFirewallRule -DisplayName "PL block $exe" -Direction Outbound -Action Block -Profile Any -Program $path | Out-Null
}

foreach ($e in 'Intel_PIE_Service.exe', 'IntelAudioService.exe', 'IntelCpHDCPSvc.exe', 'ipf_helper.exe', 'ipf_uf.exe',
               'ipfsvc.exe', 'jhi_service.exe', 'OneApp.IGCC.WinService.exe', 'WMIRegistrationService.exe') { Block $e }

# analytics and connectivity extras
foreach ($s in 'Intel Analytics Service', 'Intel Connectivity Network Service', 'IDBWM') {
  if (Get-Service -Name $s -ErrorAction SilentlyContinue) { sc.exe delete "$s" | Out-Null }
}
Get-AppxPackage -AllUsers -Name 'AppUp.IntelConnectivityPerformanceSuite' | Remove-AppxPackage -AllUsers
Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq 'AppUp.IntelConnectivityPerformanceSuite' | ForEach-Object { Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName | Out-Null }
Get-WindowsDriver -Online | Where-Object { (Split-Path $_.OriginalFileName -Leaf) -in 'icpscomponent.inf', 'icpsextension.inf' } |
  ForEach-Object { pnputil /delete-driver $_.Driver /uninstall /force | Out-Null }