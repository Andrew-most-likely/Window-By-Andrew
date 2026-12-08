# Services and scheduled tasks disabled

Generated from `scripts/services-tasks.ps1`. A few tasks are already off on stock Windows.

## Services

| Service | What it is |
|---|---|
| `CDPSvc` | Connected devices platform |
| `DiagTrack` | Telemetry |
| `dmwappushservice` | Telemetry push |
| `edgeupdate` | Edge updater |
| `edgeupdatem` | Edge updater |
| `fdPHost` | Network discovery |
| `FDResPub` | Network discovery publishing |
| `icssvc` | Mobile hotspot |
| `InventorySvc` | Software inventory |
| `LanmanServer` | File sharing |
| `lfsvc` | Location |
| `lltdsvc` | Network topology discovery |
| `lmhosts` | NetBIOS helper |
| `MapsBroker` | Offline maps |
| `NetTcpPortSharing` | TCP port sharing |
| `RemoteAccess` | Routing and remote access |
| `RemoteRegistry` | Remote registry |
| `SessionEnv` | Remote Desktop config |
| `shpamsvc` | Shared PC accounts |
| `Spooler` | Printing |
| `SSDPSRV` | UPnP discovery |
| `ssh-agent` | SSH key agent |
| `TermService` | Remote Desktop |
| `TokenBroker` | Account sign-in broker |
| `tzautoupdate` | Auto time zone (MaxLockdown only) |
| `UmRdpService` | Remote Desktop redirector |
| `upnphost` | UPnP host |
| `W32Time` | Clock sync (MaxLockdown only) |
| `wcncsvc` | Wi-Fi Protected Setup |
| `webthreatdefsvc` | Phishing protection (MaxLockdown only) |
| `WinRM` | Remote management |
| `WMPNetworkSvc` | Media sharing |
| `workfolderssvc` | Work Folders |
| `WpnService` | Push notifications |

## Scheduled tasks

| Folder | Task |
|---|---|
| `\` | AsusSystemDiagnosis_DriverQuality |
| `\Microsoft\Windows\.NET Framework\` | .NET Framework NGEN v4.0.30319 64 Critical |
| `\Microsoft\Windows\.NET Framework\` | .NET Framework NGEN v4.0.30319 Critical |
| `\Microsoft\Windows\Active Directory Rights Management Services Client\` | AD RMS Rights Policy Template Management (Automated) |
| `\Microsoft\Windows\Application Experience\` | MareBackup |
| `\Microsoft\Windows\Application Experience\` | Microsoft Compatibility Appraiser Exp |
| `\Microsoft\Windows\Application Experience\` | PcaPatchDbTask |
| `\Microsoft\Windows\Application Experience\` | StartupAppTask |
| `\Microsoft\Windows\AppxDeploymentClient\` | Pre-staged app cleanup |
| `\Microsoft\Windows\Autochk\` | Proxy |
| `\Microsoft\Windows\Clip\` | License Validation |
| `\Microsoft\Windows\Customer Experience Improvement Program\` | Consolidator |
| `\Microsoft\Windows\Customer Experience Improvement Program\` | UsbCeip |
| `\Microsoft\Windows\Device Information\` | Device |
| `\Microsoft\Windows\Device Information\` | Device User |
| `\Microsoft\Windows\Device Setup\` | Driver Recovery on Reboot |
| `\Microsoft\Windows\DeviceDirectoryClient\` | HandleCommand |
| `\Microsoft\Windows\DeviceDirectoryClient\` | HandleWnsCommand |
| `\Microsoft\Windows\DeviceDirectoryClient\` | IntegrityCheck |
| `\Microsoft\Windows\DeviceDirectoryClient\` | LocateCommandUserSession |
| `\Microsoft\Windows\DeviceDirectoryClient\` | RegisterDeviceAccountChange |
| `\Microsoft\Windows\DeviceDirectoryClient\` | RegisterDeviceLocationRightsChange |
| `\Microsoft\Windows\DeviceDirectoryClient\` | RegisterDevicePeriodic24 |
| `\Microsoft\Windows\DeviceDirectoryClient\` | RegisterDevicePolicyChange |
| `\Microsoft\Windows\DeviceDirectoryClient\` | RegisterDeviceProtectionStateChanged |
| `\Microsoft\Windows\DeviceDirectoryClient\` | RegisterDeviceSettingChange |
| `\Microsoft\Windows\DeviceDirectoryClient\` | RegisterUserDevice |
| `\Microsoft\Windows\Diagnosis\` | RecommendedTroubleshootingScanner |
| `\Microsoft\Windows\Diagnosis\` | Scheduled |
| `\Microsoft\Windows\Diagnosis\` | UnexpectedCodepath |
| `\Microsoft\Windows\DiskDiagnostic\` | Microsoft-Windows-DiskDiagnosticDataCollector |
| `\Microsoft\Windows\DiskDiagnostic\` | Microsoft-Windows-DiskDiagnosticResolver |
| `\Microsoft\Windows\Feedback\Siuf\` | DmClient |
| `\Microsoft\Windows\Feedback\Siuf\` | DmClientOnScenarioDownload |
| `\Microsoft\Windows\Flighting\FeatureConfig\` | BootstrapUsageDataReporting |
| `\Microsoft\Windows\Flighting\FeatureConfig\` | GovernedFeatureUsageProcessing |
| `\Microsoft\Windows\Flighting\FeatureConfig\` | ReconcileConfigs |
| `\Microsoft\Windows\Flighting\FeatureConfig\` | ReconcileFeatures |
| `\Microsoft\Windows\Flighting\FeatureConfig\` | SafeguardsReconciliation |
| `\Microsoft\Windows\Flighting\FeatureConfig\` | UsageDataFlushing |
| `\Microsoft\Windows\Flighting\FeatureConfig\` | UsageDataReceiver |
| `\Microsoft\Windows\Flighting\FeatureConfig\` | UsageDataReporting |
| `\Microsoft\Windows\Flighting\OneSettings\` | RefreshCache |
| `\Microsoft\Windows\InstallService\` | ScanForUpdatesAsUser |
| `\Microsoft\Windows\InstallService\` | WakeUpAndContinueUpdates |
| `\Microsoft\Windows\InstallService\` | WakeUpAndScanForUpdates |
| `\Microsoft\Windows\LanguageComponentsInstaller\` | Uninstallation |
| `\Microsoft\Windows\Management\Autopilot\` | DetectHardwareChange |
| `\Microsoft\Windows\Management\Autopilot\` | RemediateHardwareChange |
| `\Microsoft\Windows\Management\Provisioning\` | MdmDiagnosticsCleanup |
| `\Microsoft\Windows\Management\Provisioning\` | Retry |
| `\Microsoft\Windows\Management\Provisioning\` | RunOnReboot |
| `\Microsoft\Windows\Maps\` | MapsToastTask |
| `\Microsoft\Windows\Maps\` | MapsUpdateTask |
| `\Microsoft\Windows\MemoryDiagnostic\` | RunFullMemoryDiagnostic |
| `\Microsoft\Windows\PerformanceTrace\` | ShowFeedbackToast |
| `\Microsoft\Windows\PerformanceTrace\` | WhesvcToast |
| `\Microsoft\Windows\Printing\` | PrintJobCleanupTask |
| `\Microsoft\Windows\PushToInstall\` | LoginCheck |
| `\Microsoft\Windows\PushToInstall\` | Registration |
| `\Microsoft\Windows\RecoveryEnvironment\` | VerifyWinRE |
| `\Microsoft\Windows\Servicing\` | OOBEFodSetup |
| `\Microsoft\Windows\SharedPC\` | Account Cleanup |
| `\Microsoft\Windows\Shell\` | ThemeAssetTask_SyncFODState |
| `\Microsoft\Windows\SoftwareProtectionPlatform\` | SvcRestartTaskLogon |
| `\Microsoft\Windows\SoftwareProtectionPlatform\` | SvcRestartTaskNetwork |
| `\Microsoft\Windows\Storage Tiers Management\` | Storage Tiers Optimization |
| `\Microsoft\Windows\Subscription\` | LicenseAcquisition |
| `\Microsoft\Windows\Sustainability\` | PowerGridForecastTask |
| `\Microsoft\Windows\Sustainability\` | SustainabilityTelemetry |
| `\Microsoft\Windows\Sysmain\` | HybridDriveCachePrepopulate |
| `\Microsoft\Windows\Sysmain\` | HybridDriveCacheRebalance |
| `\Microsoft\Windows\UpdateOrchestrator\` | Schedule Maintenance Work |
| `\Microsoft\Windows\UpdateOrchestrator\` | Schedule Wake To Work |
| `\Microsoft\Windows\User Profile Service\` | HiveUploadTask |
| `\Microsoft\Windows\Windows Error Reporting\` | QueueReporting |
| `\Microsoft\Windows\WindowsAI\ClickToDo\` | ModelCachingIdle |
| `\Microsoft\Windows\WindowsAI\ClickToDo\` | ModelCachingLimit |
| `\Microsoft\Windows\WindowsAI\ClickToDo\` | ModelCachingUpdate |
| `\Microsoft\Windows\WindowsAI\Recall\` | InitialConfiguration |
| `\Microsoft\Windows\WindowsAI\Recall\` | PolicyConfiguration |
| `\Microsoft\Windows\WindowsAI\Settings\` | InitialConfiguration |
| `\Microsoft\Windows\Work Folders\` | Work Folders Logon Synchronization |
| `\Microsoft\Windows\Work Folders\` | Work Folders Maintenance Work |
| `\Microsoft\Windows\Workplace Join\` | Automatic-Device-Join |
| `\Microsoft\Windows\Workplace Join\` | Device-Sync |
| `\Microsoft\Windows\Workplace Join\` | Recovery-Check |
