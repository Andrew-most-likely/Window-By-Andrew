# Windows Update OFF (run as admin).
foreach($s in 'wuauserv','DoSvc','UsoSvc'){ Stop-Service $s -Force -EA SilentlyContinue; Set-Service $s -StartupType Disabled }
Stop-Service WaaSMedicSvc -Force -EA SilentlyContinue
foreach($s in 'wuauserv','DoSvc','UsoSvc','WaaSMedicSvc'){ Get-NetFirewallRule -DisplayName "PL block service $s" -EA SilentlyContinue | Enable-NetFirewallRule }
Get-ScheduledTask -TaskName ScanForUpdatesAsUser -EA SilentlyContinue | Disable-ScheduledTask | Out-Null
Write-Host 'Windows Update is OFF and blocked.'
