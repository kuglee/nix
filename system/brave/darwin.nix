{ pkgs, ... }:

let
  plistFormat = pkgs.formats.plist { };

  bravePlist = plistFormat.generate "com.brave.Browser.plist" (import ./policies.nix // {
    ExtensionInstallForcelist = [
      "edlhclhffmclbhgifomamlomnfolnepa" # Elm Debug Helper
      "pejdijmoenmkgeppbflobdenhhabjlaj" # iCloud Passwords
    ];

    CloudReportingEnabled = false;
    DeviceActivityHeartbeatEnabled = false;
    DeviceMetricsReportingEnabled = false;
    DriveDisabled = true;
    HeartbeatEnabled = false;
    LogUploadEnabled = false;
    ParcelTrackingEnabled = false;
    QuickAnswersEnabled = false;
    ReportAppInventory = [ "" ];
    ReportDeviceActivityTimes = false;
    ReportDeviceAppInfo = false;
    ReportDeviceSystemInfo = false;
    ReportDeviceUsers = false;
    ReportWebsiteTelemetry = [ "" ];
  });

  restoreBravePlist = pkgs.writeShellScript "restore-brave-managed-prefs" ''
    mkdir -p "/Library/Managed Preferences"
    if ! cmp -s "${bravePlist}" "/Library/Managed Preferences/com.brave.Browser.plist" 2>/dev/null; then
      cp -f "${bravePlist}" "/Library/Managed Preferences/com.brave.Browser.plist"
      chmod 644 "/Library/Managed Preferences/com.brave.Browser.plist"
      /usr/bin/killall cfprefsd 2>/dev/null || true
    fi
  '';
in
{
  environment.systemPackages = [ pkgs.brave ];

  launchd.daemons."com.kuglee.restore-brave-managed-prefs" = {
    serviceConfig = {
      Label = "com.kuglee.restore-brave-managed-prefs";
      ProgramArguments = [ "/bin/sh" "-c" "/bin/wait4path ${restoreBravePlist} && exec ${restoreBravePlist}" ];
      RunAtLoad = true;
      WatchPaths = [ "/Library/Managed Preferences" ];
      StartInterval = 3600;
      StandardOutPath = "/var/log/restore-brave-managed-prefs.log";
      StandardErrorPath = "/var/log/restore-brave-managed-prefs.err.log";
    };
  };
}
