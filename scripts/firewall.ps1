Set-NetFirewallProfile -Profile Domain,Private,Public -Enabled True -DefaultInboundAction Block -DefaultOutboundAction Allow -LogBlocked True -LogMaxSizeKilobytes 8192
New-NetFirewallRule -DisplayName 'PL block CrossDeviceResume.exe' -Direction Outbound -Action Block -Profile Any -Program 'C:\WINDOWS\SystemApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\CrossDeviceResume.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block discovery UDP 1900,3702,5353,5355' -Direction Outbound -Action Block -Profile Any -Protocol UDP -RemotePort '1900','3702','5353','5355' | Out-Null
New-NetFirewallRule -DisplayName 'PL block LAN sharing TCP 135,139,445' -Direction Outbound -Action Block -Profile Any -Protocol TCP -RemotePort '135','139','445' | Out-Null
New-NetFirewallRule -DisplayName 'PL block NetBIOS UDP 137-139' -Direction Outbound -Action Block -Profile Any -Protocol UDP -RemotePort '137-139' | Out-Null
New-NetFirewallRule -DisplayName 'PL block SearchHost.exe' -Direction Outbound -Action Block -Profile Any -Program 'C:\WINDOWS\SystemApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\SearchHost.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service ClipSVC' -Direction Outbound -Action Block -Profile Any -Service 'ClipSVC' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service DoSvc' -Direction Outbound -Action Block -Profile Any -Service 'DoSvc' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service LicenseManager' -Direction Outbound -Action Block -Profile Any -Service 'LicenseManager' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service sppsvc' -Direction Outbound -Action Block -Profile Any -Service 'sppsvc' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service TokenBroker' -Direction Outbound -Action Block -Profile Any -Service 'TokenBroker' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service UsoSvc' -Direction Outbound -Action Block -Profile Any -Service 'UsoSvc' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service WaaSMedicSvc' -Direction Outbound -Action Block -Profile Any -Service 'WaaSMedicSvc' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service WpnService' -Direction Outbound -Action Block -Profile Any -Service 'WpnService' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service WpnUserService' -Direction Outbound -Action Block -Profile Any -Service 'WpnUserService' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service wuauserv' -Direction Outbound -Action Block -Profile Any -Service 'wuauserv' | Out-Null
New-NetFirewallRule -DisplayName 'PL block ShellExperienceHost.exe' -Direction Outbound -Action Block -Profile Any -Program 'C:\WINDOWS\SystemApps\ShellExperienceHost_cw5n1h2txyewy\ShellExperienceHost.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block StartMenuExperienceHost.exe' -Direction Outbound -Action Block -Profile Any -Program 'C:\Windows\SystemApps\Microsoft.Windows.StartMenuExperienceHost_cw5n1h2txyewy\StartMenuExperienceHost.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block TextInputHost.exe' -Direction Outbound -Action Block -Profile Any -Program 'C:\WINDOWS\SystemApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\TextInputHost.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block WSD TCP 5357,5358' -Direction Outbound -Action Block -Profile Any -Protocol TCP -RemotePort '5357','5358' | Out-Null
New-NetFirewallRule -DisplayName 'PL block CompatTelRunner.exe [System32]' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Program 'C:\WINDOWS\System32\CompatTelRunner.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block DeviceCensus.exe [System32]' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Program 'C:\WINDOWS\System32\DeviceCensus.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block DiagnosticsHub.StandardCollector.Service.exe [System32]' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Program 'C:\WINDOWS\System32\DiagnosticsHub.StandardCollector.Service.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block DNS-over-TLS TCP 853' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Protocol TCP -RemotePort '853' | Out-Null
New-NetFirewallRule -DisplayName 'PL block DNS-over-TLS UDP 853' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Protocol UDP -RemotePort '853' | Out-Null
New-NetFirewallRule -DisplayName 'PL block msedge_proxy.exe [Application]' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Program 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge_proxy.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block msedge.exe [Application]' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Program 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe' | Out-Null
New-NetFirewallRule -DisplayName 'PL block plain DNS TCP v4 (except Mullvad tunnel DNS)' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Protocol TCP -RemotePort '53' -RemoteAddress '0.0.0.0-10.64.0.0','10.64.0.2-255.255.255.255' | Out-Null
New-NetFirewallRule -DisplayName 'PL block plain DNS TCP v6' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Protocol TCP -RemotePort '53' -RemoteAddress '2000::/3' | Out-Null
New-NetFirewallRule -DisplayName 'PL block plain DNS UDP v4 (except Mullvad tunnel DNS)' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Protocol UDP -RemotePort '53' -RemoteAddress '0.0.0.0-10.64.0.0','10.64.0.2-255.255.255.255' | Out-Null
New-NetFirewallRule -DisplayName 'PL block plain DNS UDP v6' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Protocol UDP -RemotePort '53' -RemoteAddress '2000::/3' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service DiagTrack' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Service 'DiagTrack' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service dmwappushservice' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Service 'dmwappushservice' | Out-Null
New-NetFirewallRule -DisplayName 'PL block service lfsvc' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Service 'lfsvc' | Out-Null
New-NetFirewallRule -DisplayName 'PL block wsqmcons.exe [System32]' -Direction Outbound -Action Block -Profile Any -Group 'PrivacyLockdown' -Program 'C:\WINDOWS\System32\wsqmcons.exe' | Out-Null
