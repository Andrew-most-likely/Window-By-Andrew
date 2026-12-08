# Services and scheduled tasks to disable. Run as admin.
Stop-Service 'CDPSvc' -Force -EA SilentlyContinue; Set-Service 'CDPSvc' -StartupType Disabled
Stop-Service 'DiagTrack' -Force -EA SilentlyContinue; Set-Service 'DiagTrack' -StartupType Disabled
Stop-Service 'dmwappushservice' -Force -EA SilentlyContinue; Set-Service 'dmwappushservice' -StartupType Disabled
Stop-Service 'edgeupdate' -Force -EA SilentlyContinue; Set-Service 'edgeupdate' -StartupType Disabled
Stop-Service 'edgeupdatem' -Force -EA SilentlyContinue; Set-Service 'edgeupdatem' -StartupType Disabled
Stop-Service 'fdPHost' -Force -EA SilentlyContinue; Set-Service 'fdPHost' -StartupType Disabled
Stop-Service 'FDResPub' -Force -EA SilentlyContinue; Set-Service 'FDResPub' -StartupType Disabled
Stop-Service 'icssvc' -Force -EA SilentlyContinue; Set-Service 'icssvc' -StartupType Disabled
Stop-Service 'InventorySvc' -Force -EA SilentlyContinue; Set-Service 'InventorySvc' -StartupType Disabled
Stop-Service 'LanmanServer' -Force -EA SilentlyContinue; Set-Service 'LanmanServer' -StartupType Disabled
Stop-Service 'lfsvc' -Force -EA SilentlyContinue; Set-Service 'lfsvc' -StartupType Disabled
Stop-Service 'lltdsvc' -Force -EA SilentlyContinue; Set-Service 'lltdsvc' -StartupType Disabled
Stop-Service 'lmhosts' -Force -EA SilentlyContinue; Set-Service 'lmhosts' -StartupType Disabled
Stop-Service 'MapsBroker' -Force -EA SilentlyContinue; Set-Service 'MapsBroker' -StartupType Disabled
Stop-Service 'NetTcpPortSharing' -Force -EA SilentlyContinue; Set-Service 'NetTcpPortSharing' -StartupType Disabled
Stop-Service 'RemoteAccess' -Force -EA SilentlyContinue; Set-Service 'RemoteAccess' -StartupType Disabled
Stop-Service 'RemoteRegistry' -Force -EA SilentlyContinue; Set-Service 'RemoteRegistry' -StartupType Disabled
Stop-Service 'SessionEnv' -Force -EA SilentlyContinue; Set-Service 'SessionEnv' -StartupType Disabled
Stop-Service 'shpamsvc' -Force -EA SilentlyContinue; Set-Service 'shpamsvc' -StartupType Disabled
Stop-Service 'Spooler' -Force -EA SilentlyContinue; Set-Service 'Spooler' -StartupType Disabled
Stop-Service 'SSDPSRV' -Force -EA SilentlyContinue; Set-Service 'SSDPSRV' -StartupType Disabled
Stop-Service 'ssh-agent' -Force -EA SilentlyContinue; Set-Service 'ssh-agent' -StartupType Disabled
Stop-Service 'TermService' -Force -EA SilentlyContinue; Set-Service 'TermService' -StartupType Disabled
Stop-Service 'TokenBroker' -Force -EA SilentlyContinue; Set-Service 'TokenBroker' -StartupType Disabled
Stop-Service 'tzautoupdate' -Force -EA SilentlyContinue; Set-Service 'tzautoupdate' -StartupType Disabled
Stop-Service 'UmRdpService' -Force -EA SilentlyContinue; Set-Service 'UmRdpService' -StartupType Disabled
Stop-Service 'upnphost' -Force -EA SilentlyContinue; Set-Service 'upnphost' -StartupType Disabled
Stop-Service 'W32Time' -Force -EA SilentlyContinue; Set-Service 'W32Time' -StartupType Disabled
Stop-Service 'wcncsvc' -Force -EA SilentlyContinue; Set-Service 'wcncsvc' -StartupType Disabled
Stop-Service 'webthreatdefsvc' -Force -EA SilentlyContinue; Set-Service 'webthreatdefsvc' -StartupType Disabled
Stop-Service 'WinRM' -Force -EA SilentlyContinue; Set-Service 'WinRM' -StartupType Disabled
Stop-Service 'WMPNetworkSvc' -Force -EA SilentlyContinue; Set-Service 'WMPNetworkSvc' -StartupType Disabled
Stop-Service 'workfolderssvc' -Force -EA SilentlyContinue; Set-Service 'workfolderssvc' -StartupType Disabled
Stop-Service 'WpnService' -Force -EA SilentlyContinue; Set-Service 'WpnService' -StartupType Disabled

# Scheduled tasks that are Disabled right now (a few are Windows defaults)
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\.NET Framework\' -TaskName '.NET Framework NGEN v4.0.30319 64 Critical' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\.NET Framework\' -TaskName '.NET Framework NGEN v4.0.30319 Critical' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Active Directory Rights Management Services Client\' -TaskName 'AD RMS Rights Policy Template Management (Automated)' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' -TaskName 'MareBackup' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' -TaskName 'Microsoft Compatibility Appraiser Exp' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' -TaskName 'PcaPatchDbTask' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' -TaskName 'StartupAppTask' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\AppxDeploymentClient\' -TaskName 'Pre-staged app cleanup' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Autochk\' -TaskName 'Proxy' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Clip\' -TaskName 'License Validation' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Customer Experience Improvement Program\' -TaskName 'Consolidator' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Customer Experience Improvement Program\' -TaskName 'UsbCeip' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Device Information\' -TaskName 'Device' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Device Information\' -TaskName 'Device User' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Device Setup\' -TaskName 'Driver Recovery on Reboot' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'HandleCommand' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'HandleWnsCommand' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'IntegrityCheck' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'LocateCommandUserSession' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'RegisterDeviceAccountChange' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'RegisterDeviceLocationRightsChange' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'RegisterDevicePeriodic24' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'RegisterDevicePolicyChange' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'RegisterDeviceProtectionStateChanged' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'RegisterDeviceSettingChange' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DeviceDirectoryClient\' -TaskName 'RegisterUserDevice' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Diagnosis\' -TaskName 'RecommendedTroubleshootingScanner' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Diagnosis\' -TaskName 'Scheduled' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Diagnosis\' -TaskName 'UnexpectedCodepath' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DiskDiagnostic\' -TaskName 'Microsoft-Windows-DiskDiagnosticDataCollector' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\DiskDiagnostic\' -TaskName 'Microsoft-Windows-DiskDiagnosticResolver' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Feedback\Siuf\' -TaskName 'DmClient' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Feedback\Siuf\' -TaskName 'DmClientOnScenarioDownload' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\FeatureConfig\' -TaskName 'BootstrapUsageDataReporting' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\FeatureConfig\' -TaskName 'GovernedFeatureUsageProcessing' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\FeatureConfig\' -TaskName 'ReconcileConfigs' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\FeatureConfig\' -TaskName 'ReconcileFeatures' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\FeatureConfig\' -TaskName 'SafeguardsReconciliation' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\FeatureConfig\' -TaskName 'UsageDataFlushing' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\FeatureConfig\' -TaskName 'UsageDataReceiver' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\FeatureConfig\' -TaskName 'UsageDataReporting' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Flighting\OneSettings\' -TaskName 'RefreshCache' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\InstallService\' -TaskName 'ScanForUpdatesAsUser' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\InstallService\' -TaskName 'WakeUpAndContinueUpdates' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\InstallService\' -TaskName 'WakeUpAndScanForUpdates' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\LanguageComponentsInstaller\' -TaskName 'Uninstallation' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Management\Autopilot\' -TaskName 'DetectHardwareChange' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Management\Autopilot\' -TaskName 'RemediateHardwareChange' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Management\Provisioning\' -TaskName 'MdmDiagnosticsCleanup' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Management\Provisioning\' -TaskName 'Retry' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Management\Provisioning\' -TaskName 'RunOnReboot' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Maps\' -TaskName 'MapsToastTask' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Maps\' -TaskName 'MapsUpdateTask' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\MemoryDiagnostic\' -TaskName 'RunFullMemoryDiagnostic' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\PerformanceTrace\' -TaskName 'ShowFeedbackToast' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\PerformanceTrace\' -TaskName 'WhesvcToast' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Printing\' -TaskName 'PrintJobCleanupTask' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\PushToInstall\' -TaskName 'LoginCheck' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\PushToInstall\' -TaskName 'Registration' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\RecoveryEnvironment\' -TaskName 'VerifyWinRE' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Servicing\' -TaskName 'OOBEFodSetup' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\SharedPC\' -TaskName 'Account Cleanup' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Shell\' -TaskName 'ThemeAssetTask_SyncFODState' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\SoftwareProtectionPlatform\' -TaskName 'SvcRestartTaskLogon' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\SoftwareProtectionPlatform\' -TaskName 'SvcRestartTaskNetwork' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Storage Tiers Management\' -TaskName 'Storage Tiers Optimization' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Subscription\' -TaskName 'LicenseAcquisition' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Sustainability\' -TaskName 'PowerGridForecastTask' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Sustainability\' -TaskName 'SustainabilityTelemetry' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Sysmain\' -TaskName 'HybridDriveCachePrepopulate' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Sysmain\' -TaskName 'HybridDriveCacheRebalance' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\UpdateOrchestrator\' -TaskName 'Schedule Maintenance Work' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\UpdateOrchestrator\' -TaskName 'Schedule Wake To Work' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\User Profile Service\' -TaskName 'HiveUploadTask' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Windows Error Reporting\' -TaskName 'QueueReporting' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\WindowsAI\ClickToDo\' -TaskName 'ModelCachingIdle' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\WindowsAI\ClickToDo\' -TaskName 'ModelCachingLimit' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\WindowsAI\ClickToDo\' -TaskName 'ModelCachingUpdate' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\WindowsAI\Recall\' -TaskName 'InitialConfiguration' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\WindowsAI\Recall\' -TaskName 'PolicyConfiguration' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\WindowsAI\Settings\' -TaskName 'InitialConfiguration' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Work Folders\' -TaskName 'Work Folders Logon Synchronization' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Work Folders\' -TaskName 'Work Folders Maintenance Work' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Workplace Join\' -TaskName 'Automatic-Device-Join' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Workplace Join\' -TaskName 'Device-Sync' -EA SilentlyContinue | Out-Null
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Workplace Join\' -TaskName 'Recovery-Check' -EA SilentlyContinue | Out-Null
