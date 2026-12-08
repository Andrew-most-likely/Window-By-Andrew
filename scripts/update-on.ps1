# Windows Update ON (run as admin). Re-run update-off.ps1 when finished.
foreach($s in 'wuauserv','DoSvc','UsoSvc'){ Set-Service $s -StartupType Manual }
foreach($s in 'wuauserv','DoSvc','UsoSvc','WaaSMedicSvc'){ Get-NetFirewallRule -DisplayName "PL block service $s" -EA SilentlyContinue | Disable-NetFirewallRule }
Get-ScheduledTask -TaskName ScanForUpdatesAsUser -EA SilentlyContinue | Enable-ScheduledTask | Out-Null
Start-Service wuauserv,UsoSvc
Write-Host 'Windows Update is ON. Open Settings > Windows Update, or run: UsoClient StartScan'
