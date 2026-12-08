# OPTIONAL, Realtek / Dolby audio only. Run by setup.ps1 -Audio (admin).
$ErrorActionPreference = 'Continue'
function Block($exe) {
  $path = (Get-ChildItem C:\Windows\System32\DriverStore\FileRepository -Recurse -Filter $exe -ErrorAction SilentlyContinue | Sort-Object LastWriteTime | Select-Object -Last 1).FullName
  if (-not $path) { Write-Host "   not on this PC: $exe"; return }
  Get-NetFirewallRule -DisplayName "PL block $exe" -ErrorAction SilentlyContinue | Remove-NetFirewallRule
  New-NetFirewallRule -DisplayName "PL block $exe" -Direction Outbound -Action Block -Profile Any -Program $path | Out-Null
}

Block 'RtkAudUService64.exe'
Block 'DAX3API.exe'