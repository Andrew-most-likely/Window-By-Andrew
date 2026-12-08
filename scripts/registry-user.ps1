# Per-user registry settings. Lines under Software\Policies need admin.

# --- User policies (admin)
reg add 'HKCU\Software\Policies\Microsoft\Windows\CloudContent' /v 'DisableSpotlightCollectionOnDesktop' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Policies\Microsoft\Windows\Explorer' /v 'HideRecommendedSection' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Policies\Microsoft\Windows\Explorer' /v 'DisableSearchBoxSuggestions' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Policies\Microsoft\Windows\WindowsAI' /v 'DisableClickToDo' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Policies\Microsoft\Windows\WindowsAI' /v 'DisableAIDataAnalysis' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot' /v 'TurnOffWindowsCopilot' /t REG_DWORD /d '1' /f

# --- Explorer and taskbar
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'Hidden' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'HideFileExt' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'HideIcons' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'LaunchTo' /t REG_DWORD /d '4294967295' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'UseCompactMode' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'ShowTaskViewButton' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'ShowCopilotButton' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'SnapAssist' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'EnableSnapBar' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'EnableSnapAssistFlyout' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'DisablePreviewDesktop' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'IsBatteryPercentageEnabled' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'ShowSecondsInSystemClock' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'AutoCheckSelect' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'Start_TrackProgs' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'Start_TrackDocs' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'Start_IrisRecommendations' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'Start_AccountNotifications' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' /v 'ShowSyncProviderNotifications' /t REG_DWORD /d '0' /f

# --- End task on taskbar
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings' /v 'TaskbarEndTask' /t REG_DWORD /d '1' /f

# --- Search box hidden, Bing off
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Search' /v 'SearchboxTaskbarMode' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Search' /v 'BingSearchEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Search' /v 'CortanaConsent' /t REG_DWORD /d '0' /f

# --- Search privacy
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\SearchSettings' /v 'IsMSACloudSearchEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\SearchSettings' /v 'IsAADCloudSearchEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\SearchSettings' /v 'IsDeviceSearchHistoryEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\SearchSettings' /v 'IsDynamicSearchBoxEnabled' /t REG_DWORD /d '0' /f

# --- Start menu
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Start' /v 'ShowFrequentList' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Start' /v 'ShowRecentList' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Start' /v 'ShowSuggestedFiles' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Start' /v 'ShowRecentSection' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Start' /v 'ShowPinnedSection' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Start' /v 'ShowAllAppsSection' /t REG_DWORD /d '1' /f

# --- Dark theme
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' /v 'AppsUseLightTheme' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' /v 'SystemUsesLightTheme' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' /v 'EnableTransparency' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' /v 'ColorPrevalence' /t REG_DWORD /d '0' /f

# --- Accent colour
reg add 'HKCU\Software\Microsoft\Windows\DWM' /v 'AccentColor' /t REG_DWORD /d '4292114432' /f
reg add 'HKCU\Software\Microsoft\Windows\DWM' /v 'ColorizationColor' /t REG_DWORD /d '3288365268' /f
reg add 'HKCU\Software\Microsoft\Windows\DWM' /v 'ColorizationAfterglow' /t REG_DWORD /d '3288365268' /f
reg add 'HKCU\Software\Microsoft\Windows\DWM' /v 'ColorPrevalence' /t REG_DWORD /d '0' /f

# --- Lock delay
reg add 'HKCU\Control Panel\Desktop' /v 'DelayLockInterval' /t REG_DWORD /d '900' /f

# --- Keyboard
reg add 'HKCU\Control Panel\Keyboard' /v 'KeyboardDelay' /t REG_SZ /d '1' /f
reg add 'HKCU\Control Panel\Keyboard' /v 'KeyboardSpeed' /t REG_SZ /d '31' /f

# --- Mouse
reg add 'HKCU\Control Panel\Mouse' /v 'MouseSpeed' /t REG_SZ /d '1' /f
reg add 'HKCU\Control Panel\Mouse' /v 'MouseSensitivity' /t REG_SZ /d '10' /f
reg add 'HKCU\Control Panel\Mouse' /v 'MouseThreshold1' /t REG_SZ /d '6' /f
reg add 'HKCU\Control Panel\Mouse' /v 'MouseThreshold2' /t REG_SZ /d '10' /f

# --- Sticky keys shortcut
reg add 'HKCU\Control Panel\Accessibility\StickyKeys' /v 'Flags' /t REG_SZ /d '506' /f

# --- Clipboard history
reg add 'HKCU\Software\Microsoft\Clipboard' /v 'EnableClipboardHistory' /t REG_DWORD /d '1' /f

# --- Notifications off
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\PushNotifications' /v 'ToastEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\PushNotifications' /v 'LockScreenToastEnabled' /t REG_DWORD /d '0' /f

# --- Notification sounds / lock screen
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings' /v 'NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings' /v 'NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings' /v 'NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND' /t REG_DWORD /d '0' /f

# --- Game bar / DVR off
reg add 'HKCU\Software\Microsoft\GameBar' /v 'UseNexusForGameBarEnabled' /t REG_DWORD /d '0' /f

# --- Game DVR
reg add 'HKCU\System\GameConfigStore' /v 'GameDVR_Enabled' /t REG_DWORD /d '0' /f

# --- App capture
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR' /v 'AppCaptureEnabled' /t REG_DWORD /d '0' /f

# --- Suggestions and ads
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SilentInstalledAppsEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SoftLandingEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SystemPaneSuggestionsEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'RotatingLockScreenOverlayEnabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-310093Enabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-338387Enabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-338388Enabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-338389Enabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-338393Enabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-353694Enabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-353696Enabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-353698Enabled' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' /v 'SubscribedContent-88000326Enabled' /t REG_DWORD /d '0' /f

# --- Ad ID
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo' /v 'Enabled' /t REG_DWORD /d '0' /f

# --- Tailored experiences
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Privacy' /v 'TailoredExperiencesWithDiagnosticDataEnabled' /t REG_DWORD /d '0' /f

# --- Typing data
reg add 'HKCU\Software\Microsoft\Input\TIPC' /v 'Enabled' /t REG_DWORD /d '0' /f

# --- Inking
reg add 'HKCU\Software\Microsoft\InputPersonalization' /v 'RestrictImplicitInkCollection' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\InputPersonalization' /v 'RestrictImplicitTextCollection' /t REG_DWORD /d '1' /f

# --- Contacts harvest
reg add 'HKCU\Software\Microsoft\InputPersonalization\TrainedDataStore' /v 'HarvestContacts' /t REG_DWORD /d '0' /f

# --- Feedback prompts
reg add 'HKCU\Software\Microsoft\Siuf\Rules' /v 'NumberOfSIUFInPeriod' /t REG_DWORD /d '0' /f

# --- Setup nag
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement' /v 'ScoobeSystemSettingEnabled' /t REG_DWORD /d '0' /f

# --- Language list opt-out
reg add 'HKCU\Control Panel\International\User Profile' /v 'HttpAcceptLanguageOptOut' /t REG_DWORD /d '1' /f

# --- Web content SmartScreen OFF (weakens security)
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\AppHost' /v 'EnableWebContentEvaluation' /t REG_DWORD /d '0' /f

# --- Online speech off
reg add 'HKCU\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy' /v 'HasAccepted' /t REG_DWORD /d '0' /f

# --- Phone link / cross device
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Mobility' /v 'OptedIn' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Mobility' /v 'CrossDeviceEnabled' /t REG_DWORD /d '0' /f

# --- Storage Sense
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy' /v '01' /t REG_DWORD /d '0' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy' /v '04' /t REG_DWORD /d '1' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy' /v '2048' /t REG_DWORD /d '0' /f

# --- Hidden desktop icon
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel' /v '{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}' /t REG_DWORD /d '1' /f

# --- App permissions
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location' /v 'Value' /t REG_SZ /d 'Deny' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\activity' /v 'Value' /t REG_SZ /d 'Deny' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics' /v 'Value' /t REG_SZ /d 'Deny' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appointments' /v 'Value' /t REG_SZ /d 'Deny' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\broadFileSystemAccess' /v 'Value' /t REG_SZ /d 'Deny' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\contacts' /v 'Value' /t REG_SZ /d 'Deny' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\email' /v 'Value' /t REG_SZ /d 'Deny' /f
reg add 'HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userAccountInformation' /v 'Value' /t REG_SZ /d 'Deny' /f

# Apply: sign out and in again.
