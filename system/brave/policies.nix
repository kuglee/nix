# Brave policies shared by macOS and NixOS
{
  # Brave features
  BraveAIChatEnabled = false;
  BraveNewsDisabled = true;
  BraveP3AEnabled = false;
  BraveRewardsDisabled = true;
  BraveSpeedreaderEnabled = false;
  BraveStatsPingEnabled = false;
  BraveTalkDisabled = true;
  BraveVPNDisabled = true;
  BraveWalletDisabled = true;
  BraveWaybackMachineEnabled = false;
  BraveWebDiscoveryEnabled = false;
  TorDisabled = true;

  # Browser behaviour
  AlternateErrorPagesEnabled = false;
  AutofillCreditCardEnabled = false;
  BackgroundModeEnabled = false;
  BookmarkBarEnabled = false;
  BrowserGuestModeEnabled = false;
  BrowserSignin = 0;
  BuiltInDnsClientEnabled = false;
  DefaultBrowserSettingEnabled = true;
  ExtensionManifestV2Availability = 2;
  MemorySaverEnabled = true;
  MetricsReportingEnabled = false;
  PasswordLeakDetectionEnabled = false;
  PasswordManagerEnabled = false;
  PasswordSharingEnabled = false;
  RelatedWebsiteSetsEnabled = false;
  SafeBrowsingDeepScanningEnabled = false;
  SafeBrowsingExtendedReportingEnabled = false;
  SafeBrowsingSurveysEnabled = false;
  ShoppingListEnabled = false;
  ShowHomeButton = false;
  TranslateEnabled = false;

  # Site permissions (2 = block)
  DefaultGeolocationSetting = 2;
  DefaultLocalFontsSetting = 2;
  DefaultNotificationsSetting = 2;
  DefaultSensorsSetting = 2;
  DefaultSerialGuardSetting = 2;

  # Search
  DefaultSearchProviderEnabled = true;
  DefaultSearchProviderName = "Google";
  DefaultSearchProviderSearchURL = "https://www.google.com/search?q={searchTerms}";

  # Web apps
  WebAppInstallForceList = [
    {
      url = "https://www.facebook.com/?ref=homescreenpwa";
      default_launch_container = "window";
    }
  ];
}
