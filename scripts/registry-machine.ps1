# Machine-wide registry settings. Run as admin.
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'AIModeSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'AutofillPredictionSettings' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'ChromeSuggestionsSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'CreateThemesSettings' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'DevToolsGenAiSettings' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'FindAndFillWithGeminiSettings' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'GeminiSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'GeminiSparkSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'GenAILocalFoundationalModelSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'HelpMeWriteSettings' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'HistorySearchSettings' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'SearchContentSharingSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'SmartTabSharingSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'TabCompareSettings' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'ThirdPartyAiChatSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'VoiceTypingSettings' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'MetricsReportingEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'UrlKeyedAnonymizedDataCollectionEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'FeedbackSurveysEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'SafeBrowsingExtendedReportingEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'SyncDisabled' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'BrowserSignin' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'DefaultGeolocationSetting' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'ChromeVariations' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'DomainReliabilityAllowed' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'SpellCheckServiceEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'BackgroundModeEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'PrivacySandboxPromptEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'PrivacySandboxAdMeasurementEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'PrivacySandboxAdTopicsEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'PrivacySandboxSiteEnabledAdsEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'DnsOverHttpsMode' /t REG_SZ /d 'secure' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'DnsOverHttpsTemplates' /t REG_SZ /d 'https://base.dns.mullvad.net/dns-query' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'EnableMediaRouter' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Google\Chrome' /v 'WebRtcIPHandling' /t REG_SZ /d 'default_public_interface_only' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'CopilotCDPPageContext' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'CopilotPageContext' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'HubsSidebarEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'Microsoft365CopilotChatIconEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'EdgeEntraCopilotPageContext' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'EdgeHistoryAISearchEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'ComposeInlineEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'GenAILocalFoundationalModelSettings' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'NewTabPageBingChatEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'NewTabPageContentEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'NewTabPageHideDefaultTopSites' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'EdgeShoppingAssistantEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'TabServicesEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'AlternateErrorPagesEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'UserFeedbackAllowed' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'ShowRecommendationsEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'WalletDonationEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'HideFirstRunExperience' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'DefaultBrowserSettingEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'DefaultBrowserSettingsCampaignEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'SpotlightExperiencesAndRecommendationsEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'ShowAcrobatSubscriptionButton' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'PersonalizationReportingEnabled' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Edge' /v 'DiagnosticData' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\FindMyDevice' /v 'AllowFindMyDevice' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\MRT' /v 'DontReportInfectionInformation' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9' /v 'ACSettingIndex' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9' /v 'DCSettingIndex' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\SQMClient\Windows' /v 'CEIPEnable' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo' /v 'DisabledByGroupPolicy' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat' /v 'DisableInventory' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat' /v 'AITEnable' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat' /v 'DisableUAR' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent' /v 'DisableWindowsConsumerFeatures' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent' /v 'DisableSoftLanding' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' /v 'AllowTelemetry' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' /v 'DoNotShowFeedbackNotifications' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' /v 'DisableOneSettingsDownloads' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' /v 'LimitDiagnosticLogCollection' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' /v 'LimitDumpCollection' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' /v 'AllowDeviceNameInTelemetry' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' /v 'DisableTelemetryOptInChangeNotification' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' /v 'LimitEnhancedDiagnosticDataWindowsAnalytics' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization' /v 'DODownloadMode' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata' /v 'PreventDeviceMetadataFromNetwork' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR' /v 'AllowGameDVR' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports' /v 'PreventHandwritingErrorReports' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors' /v 'DisableLocation' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors' /v 'DisableLocationScripting' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors' /v 'DisableWindowsLocationProvider' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\Network Connections' /v 'NC_ShowSharedAccessUI' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator' /v 'NoActiveProbe' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive' /v 'DisableFileSyncNGSC' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization' /v 'NoLockScreen' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync' /v 'DisableSettingSync' /t REG_DWORD /d '2' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync' /v 'DisableSettingSyncUserOverride' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\System' /v 'UploadUserActivities' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\System' /v 'EnableActivityFeed' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\System' /v 'PublishUserActivities' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\System' /v 'AllowCrossDeviceClipboard' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\System' /v 'EnableCdp' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\TabletPC' /v 'PreventHandwritingDataSharing' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search' /v 'ConnectedSearchUseWeb' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search' /v 'AllowCloudSearch' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search' /v 'DisableWebSearch' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' /v 'DisableClickToDo' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' /v 'DisableAIDataAnalysis' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' /v 'AllowRecallEnablement' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' /v 'TurnOffSavingSnapshots' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot' /v 'TurnOffWindowsCopilot' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate' /v 'ExcludeWUDriversInQualityUpdate' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU' /v 'NoAutoRebootWithLoggedOnUsers' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient' /v 'EnableMulticast' /t REG_DWORD /d '0' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient' /v 'DisableSmartNameResolution' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers' /v 'DisableWebPnPDownload' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Policies\WindowsNotepad' /v 'DisableAIFeatures' /t REG_DWORD /d '1' /f

# --- Telemetry (non-policy path)
reg add 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection' /v 'AllowTelemetry' /t REG_DWORD /d '0' /f

# --- Hide Settings home page
reg add 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer' /v 'SettingsPageVisibility' /t REG_SZ /d 'hide:home' /f

# --- Windows Error Reporting off
reg add 'HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting' /v 'Disabled' /t REG_DWORD /d '1' /f

# --- SmartScreen for apps OFF (weakens security - think first)
reg add 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer' /v 'SmartScreenEnabled' /t REG_SZ /d 'Off' /f

# --- Defender notification muting
reg add 'HKLM\SOFTWARE\Microsoft\Windows Defender Security Center\Notifications' /v 'DisableEnhancedNotifications' /t REG_DWORD /d '1' /f

# --- Defender notification muting 2
reg add 'HKLM\SOFTWARE\Microsoft\Windows Defender Security Center\Virus and threat protection' /v 'SummaryNotificationDisabled' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Microsoft\Windows Defender Security Center\Virus and threat protection' /v 'NoActionNotificationDisabled' /t REG_DWORD /d '1' /f
reg add 'HKLM\SOFTWARE\Microsoft\Windows Defender Security Center\Virus and threat protection' /v 'FilesBlockedNotificationDisabled' /t REG_DWORD /d '1' /f

# --- Location denied
reg add 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location' /v 'Value' /t REG_SZ /d 'Deny' /f

# --- Fast startup off
reg add 'HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power' /v 'HiberbootEnabled' /t REG_DWORD /d '0' /f

# --- DiagTrack autologger off
reg add 'HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\Diagtrack-Listener' /v 'Start' /t REG_DWORD /d '0' /f

# --- RDP off
reg add 'HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server' /v 'fDenyTSConnections' /t REG_DWORD /d '1' /f

# --- Remote Assistance off
reg add 'HKLM\SYSTEM\CurrentControlSet\Control\Remote Assistance' /v 'fAllowToGetHelp' /t REG_DWORD /d '0' /f

# --- Per-user service templates disabled (reboot)
reg add 'HKLM\SYSTEM\CurrentControlSet\Services\CDPUserSvc' /v 'Start' /t REG_DWORD /d '4' /f
reg add 'HKLM\SYSTEM\CurrentControlSet\Services\WpnUserService' /v 'Start' /t REG_DWORD /d '4' /f
reg add 'HKLM\SYSTEM\CurrentControlSet\Services\webthreatdefusersvc' /v 'Start' /t REG_DWORD /d '4' /f
