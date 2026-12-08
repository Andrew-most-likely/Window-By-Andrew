# Machine registry changes

Generated from `scripts/registry-machine.ps1`. The script is the source of truth.

**Only with `-MaxLockdown`:** `SmartScreenEnabled`, the `Windows Defender Security Center` values and `webthreatdefusersvc`.

## `HKLM\SOFTWARE\Microsoft\Windows Defender Security Center\Notifications`

| Value | Data |
|---|---|
| `DisableEnhancedNotifications` | `1` |

## `HKLM\SOFTWARE\Microsoft\Windows Defender Security Center\Virus and threat protection`

| Value | Data |
|---|---|
| `SummaryNotificationDisabled` | `1` |
| `NoActionNotificationDisabled` | `1` |
| `FilesBlockedNotificationDisabled` | `1` |

## `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location`

| Value | Data |
|---|---|
| `Value` | `Deny` |

## `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer`

| Value | Data |
|---|---|
| `SmartScreenEnabled` | `Off` |

## `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection`

| Value | Data |
|---|---|
| `AllowTelemetry` | `0` |

## `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer`

| Value | Data |
|---|---|
| `SettingsPageVisibility` | `hide:home` |

## `HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting`

| Value | Data |
|---|---|
| `Disabled` | `1` |

## `HKLM\SOFTWARE\Policies\Google\Chrome`

| Value | Data |
|---|---|
| `AIModeSettings` | `1` |
| `AutofillPredictionSettings` | `2` |
| `ChromeSuggestionsSettings` | `1` |
| `CreateThemesSettings` | `2` |
| `DevToolsGenAiSettings` | `2` |
| `FindAndFillWithGeminiSettings` | `2` |
| `GeminiSettings` | `1` |
| `GeminiSparkSettings` | `1` |
| `GenAILocalFoundationalModelSettings` | `1` |
| `HelpMeWriteSettings` | `2` |
| `HistorySearchSettings` | `2` |
| `SearchContentSharingSettings` | `1` |
| `SmartTabSharingSettings` | `1` |
| `TabCompareSettings` | `2` |
| `ThirdPartyAiChatSettings` | `1` |
| `VoiceTypingSettings` | `2` |
| `MetricsReportingEnabled` | `0` |
| `UrlKeyedAnonymizedDataCollectionEnabled` | `0` |
| `FeedbackSurveysEnabled` | `0` |
| `SafeBrowsingExtendedReportingEnabled` | `0` |
| `SyncDisabled` | `1` |
| `BrowserSignin` | `0` |
| `DefaultGeolocationSetting` | `2` |
| `ChromeVariations` | `2` |
| `DomainReliabilityAllowed` | `0` |
| `SpellCheckServiceEnabled` | `0` |
| `BackgroundModeEnabled` | `0` |
| `PrivacySandboxPromptEnabled` | `0` |
| `PrivacySandboxAdMeasurementEnabled` | `0` |
| `PrivacySandboxAdTopicsEnabled` | `0` |
| `PrivacySandboxSiteEnabledAdsEnabled` | `0` |
| `DnsOverHttpsMode` | `secure` |
| `DnsOverHttpsTemplates` | `https://base.dns.mullvad.net/dns-query` |
| `EnableMediaRouter` | `0` |
| `WebRtcIPHandling` | `default_public_interface_only` |

## `HKLM\SOFTWARE\Policies\Microsoft\Edge`

| Value | Data |
|---|---|
| `CopilotCDPPageContext` | `0` |
| `CopilotPageContext` | `0` |
| `HubsSidebarEnabled` | `0` |
| `Microsoft365CopilotChatIconEnabled` | `0` |
| `EdgeEntraCopilotPageContext` | `0` |
| `EdgeHistoryAISearchEnabled` | `0` |
| `ComposeInlineEnabled` | `0` |
| `GenAILocalFoundationalModelSettings` | `1` |
| `NewTabPageBingChatEnabled` | `0` |
| `NewTabPageContentEnabled` | `0` |
| `NewTabPageHideDefaultTopSites` | `1` |
| `EdgeShoppingAssistantEnabled` | `0` |
| `TabServicesEnabled` | `0` |
| `AlternateErrorPagesEnabled` | `0` |
| `UserFeedbackAllowed` | `0` |
| `ShowRecommendationsEnabled` | `0` |
| `WalletDonationEnabled` | `0` |
| `HideFirstRunExperience` | `0` |
| `DefaultBrowserSettingEnabled` | `0` |
| `DefaultBrowserSettingsCampaignEnabled` | `0` |
| `SpotlightExperiencesAndRecommendationsEnabled` | `0` |
| `ShowAcrobatSubscriptionButton` | `0` |
| `PersonalizationReportingEnabled` | `0` |
| `DiagnosticData` | `0` |

## `HKLM\SOFTWARE\Policies\Microsoft\FindMyDevice`

| Value | Data |
|---|---|
| `AllowFindMyDevice` | `0` |

## `HKLM\SOFTWARE\Policies\Microsoft\MRT`

| Value | Data |
|---|---|
| `DontReportInfectionInformation` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9`

| Value | Data |
|---|---|
| `ACSettingIndex` | `0` |
| `DCSettingIndex` | `0` |

## `HKLM\SOFTWARE\Policies\Microsoft\SQMClient\Windows`

| Value | Data |
|---|---|
| `CEIPEnable` | `0` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient`

| Value | Data |
|---|---|
| `EnableMulticast` | `0` |
| `DisableSmartNameResolution` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers`

| Value | Data |
|---|---|
| `DisableWebPnPDownload` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo`

| Value | Data |
|---|---|
| `DisabledByGroupPolicy` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat`

| Value | Data |
|---|---|
| `DisableInventory` | `1` |
| `AITEnable` | `0` |
| `DisableUAR` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent`

| Value | Data |
|---|---|
| `DisableWindowsConsumerFeatures` | `1` |
| `DisableSoftLanding` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection`

| Value | Data |
|---|---|
| `AllowTelemetry` | `0` |
| `DoNotShowFeedbackNotifications` | `1` |
| `DisableOneSettingsDownloads` | `1` |
| `LimitDiagnosticLogCollection` | `1` |
| `LimitDumpCollection` | `1` |
| `AllowDeviceNameInTelemetry` | `0` |
| `DisableTelemetryOptInChangeNotification` | `1` |
| `LimitEnhancedDiagnosticDataWindowsAnalytics` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization`

| Value | Data |
|---|---|
| `DODownloadMode` | `0` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata`

| Value | Data |
|---|---|
| `PreventDeviceMetadataFromNetwork` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR`

| Value | Data |
|---|---|
| `AllowGameDVR` | `0` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports`

| Value | Data |
|---|---|
| `PreventHandwritingErrorReports` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors`

| Value | Data |
|---|---|
| `DisableLocation` | `1` |
| `DisableLocationScripting` | `1` |
| `DisableWindowsLocationProvider` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections`

| Value | Data |
|---|---|
| `NC_ShowSharedAccessUI` | `0` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator`

| Value | Data |
|---|---|
| `NoActiveProbe` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive`

| Value | Data |
|---|---|
| `DisableFileSyncNGSC` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization`

| Value | Data |
|---|---|
| `NoLockScreen` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync`

| Value | Data |
|---|---|
| `DisableSettingSync` | `2` |
| `DisableSettingSyncUserOverride` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\System`

| Value | Data |
|---|---|
| `UploadUserActivities` | `0` |
| `EnableActivityFeed` | `0` |
| `PublishUserActivities` | `0` |
| `AllowCrossDeviceClipboard` | `0` |
| `EnableCdp` | `0` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\TabletPC`

| Value | Data |
|---|---|
| `PreventHandwritingDataSharing` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search`

| Value | Data |
|---|---|
| `ConnectedSearchUseWeb` | `0` |
| `AllowCloudSearch` | `0` |
| `DisableWebSearch` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI`

| Value | Data |
|---|---|
| `DisableClickToDo` | `1` |
| `DisableAIDataAnalysis` | `1` |
| `AllowRecallEnablement` | `0` |
| `TurnOffSavingSnapshots` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot`

| Value | Data |
|---|---|
| `TurnOffWindowsCopilot` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate`

| Value | Data |
|---|---|
| `ExcludeWUDriversInQualityUpdate` | `1` |

## `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU`

| Value | Data |
|---|---|
| `NoAutoRebootWithLoggedOnUsers` | `1` |

## `HKLM\SOFTWARE\Policies\WindowsNotepad`

| Value | Data |
|---|---|
| `DisableAIFeatures` | `1` |

## `HKLM\SYSTEM\CurrentControlSet\Control\Remote Assistance`

| Value | Data |
|---|---|
| `fAllowToGetHelp` | `0` |

## `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power`

| Value | Data |
|---|---|
| `HiberbootEnabled` | `0` |

## `HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server`

| Value | Data |
|---|---|
| `fDenyTSConnections` | `1` |

## `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Diagtrack-Listener`

| Value | Data |
|---|---|
| `Start` | `0` |

## `HKLM\SYSTEM\CurrentControlSet\Services\CDPUserSvc`

| Value | Data |
|---|---|
| `Start` | `4` |

## `HKLM\SYSTEM\CurrentControlSet\Services\webthreatdefusersvc`

| Value | Data |
|---|---|
| `Start` | `4` |

## `HKLM\SYSTEM\CurrentControlSet\Services\WpnUserService`

| Value | Data |
|---|---|
| `Start` | `4` |
