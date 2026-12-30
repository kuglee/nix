{ config, inputs, pkgs, ... }:

{
  imports = [
    ../../system/common.nix
    ../../system/brave/darwin.nix
  ];

  home-manager.users.kuglee = ../../home/darwin.nix;

  nixpkgs.overlays = [
    (import ../../pkgs)
  ];

  environment.systemPackages = with pkgs; [
    defaultbrowser
    ghostty-bin
    mas
    nss
    xcbeautify
    yabai

    # GUI apps
    appcleaner
    keka

    # Custom apps
    display-pilot
    forklift
    hammerspoon
    injection-next
    kinesis-smart-set-app
    sf-symbols
  ];

  system.activationScripts.installMasApps.text = ''
   /usr/bin/env mas install 1136220934 # Infuse
   /usr/bin/env mas install 1451685025 # WireGuard
  '';

  system.activationScripts.applications.text = let
    env = pkgs.buildEnv {
      name = "system-applications";
      paths = config.environment.systemPackages;
      pathsToLink = ["/Applications"];
    };
  in
    pkgs.lib.mkForce ''
      # Set up applications.
      echo "setting up /Applications..." >&2
      rm -rf /Applications/Nix\ Apps
      mkdir -p /Applications/Nix\ Apps
      find ${env}/Applications -maxdepth 1 -type l -exec readlink '{}' + |
      while read -r src; do
        app_name=$(basename "$src")
        echo "copying $src" >&2
                ${pkgs.mkalias}/bin/mkalias "$src" "/Applications/Nix Apps/$app_name"
      done
    '';

  system.primaryUser = "kuglee";
  users.users.kuglee.home = "/Users/kuglee";

  system.defaults = {
    NSGlobalDomain.ApplePressAndHoldEnabled = false;
    NSGlobalDomain.AppleShowAllExtensions = true;
    NSGlobalDomain.AppleWindowTabbingMode = "always";
    NSGlobalDomain.InitialKeyRepeat = 25;
    NSGlobalDomain.KeyRepeat = 2;
    NSGlobalDomain.NSAutomaticCapitalizationEnabled = false;
    NSGlobalDomain.NSAutomaticDashSubstitutionEnabled = false;
    NSGlobalDomain.NSAutomaticInlinePredictionEnabled = false;
    NSGlobalDomain.NSAutomaticPeriodSubstitutionEnabled = false;
    NSGlobalDomain.NSAutomaticQuoteSubstitutionEnabled = false;
    NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled = false;
    NSGlobalDomain.NSDocumentSaveNewDocumentsToCloud = false;
    NSGlobalDomain.NSNavPanelExpandedStateForSaveMode = true;
    NSGlobalDomain.NSNavPanelExpandedStateForSaveMode2 = true;
    ActivityMonitor.ShowCategory = 100;
    ActivityMonitor.SortColumn = "CPUUsage";
    ActivityMonitor.SortDirection = 0;
    WindowManager.EnableStandardClickToShowDesktop = false;
    WindowManager.StandardHideDesktopIcons = false;
    controlcenter.NowPlaying = false;
    controlcenter.Sound = true;
    dock.autohide = true;
    dock.autohide-delay = 1000.0;
    dock.orientation = "right";
    dock.persistent-apps = [];
    dock.show-process-indicators = false;
    dock.show-recents = false;
    dock.showMissionControlGestureEnabled = true;
    dock.tilesize = 1;
    dock.wvous-br-corner = 1;
    finder.AppleShowAllExtensions = true;
    finder.CreateDesktop = false;
    finder.FXPreferredViewStyle = "clmv";
    finder.NewWindowTarget = "Other";
    finder.NewWindowTargetPath = "~/Downloads";
    finder.ShowPathbar = true;
    finder.ShowStatusBar = true;
    finder._FXEnableColumnAutoSizing = true;
    hitoolbox.AppleFnUsageType = "Show Emoji & Symbols";
    loginwindow.GuestEnabled = false;
    screencapture.disable-shadow = true;
    screencapture.target = "preview";
    trackpad.TrackpadFourFingerHorizSwipeGesture = 2;
    trackpad.TrackpadFourFingerVertSwipeGesture = 2;
    trackpad.TrackpadPinch = true;
    trackpad.TrackpadThreeFingerDrag = true;
    WindowManager.StandardHideWidgets = true;

    CustomUserPreferences = {
      NSGlobalDomain = {
        AppleMenuBarVisibleInFullscreen = true;
        TSMLanguageIndicatorEnabled = false;
        AppleReduceDesktopTinting = true;
      };

      "com.apple.Spotlight" = {
        MenuItemHidden = true;
      };

      "com.brave.Browser" = {
        SUAutomaticallyUpdate = false;
        SUEnableAutomaticChecks = false;
        SUHasLaunchedBefore = true;
      };

      "net.freemacsoft.AppCleaner" = {
        SUAutomaticallyUpdate = false;
        SUEnableAutomaticChecks = false;
        SUHasLaunchedBefore = true;
      };

      "com.binarynights.ForkLift" = {
        SUAutomaticallyUpdate = false;
        SUEnableAutomaticChecks = false;
        SUHasLaunchedBefore = true;
        setupDone = true;
      };

      "org.m0k.transmission" = {
        SUAutomaticallyUpdate = false;
        SUEnableAutomaticChecks = false;
        SUHasLaunchedBefore = true;
      };
    };
  };

  system.keyboard.enableKeyMapping = true;
  system.keyboard.remapCapsLockToEscape = true;

  services.yabai.enable = true;
  services.yabai.enableScriptingAddition = true;
  services.yabai.config = {
    window_animation_duration = 0.0;
    window_opacity_duration = 0.0;
  };

  system.activationScripts.postActivation.text = ''
    # Make the menu bar settings take effect for running applications
    osascript -l JavaScript -e 'ObjC.import("Foundation"); $.NSDistributedNotificationCenter.defaultCenter.postNotificationNameObject("AppleInterfaceFullScreenMenuBarVisibilityChangedNotification", $())'

    # Set Brave as the default browser
    # NOTE: this will show a popup if the browser is not already the default
    "${pkgs.defaultbrowser}/bin/defaultbrowser" browser

    # # Disable True Tone and auto brightness
    # # from: https://medium.com/@laclementine/disable-true-tone-auto-brightness-and-set-brightness-level-with-a-script-27bda19aed8a
    # userID=$(dscl . -read /Users/${config.system.primaryUser}/ GeneratedUID | awk -F': ' '{print $2}')
    # plistPal="/usr/libexec/PlistBuddy"
    # configRoot="/private/var/root/Library/Preferences/com.apple.CoreBrightness.plist"
    # displayID=$($plistPal -c "Print :DisplayPreferences:" "$configRoot" \
    #   | grep "= Dict" \
    #   | grep -v AutoBrightnessCurve \
    #   | awk '{print $1}'
    # )
    # upsert() {
    #   local path="$1" type="$2" value="$3" file="$4"
    #   $plistPal -c "Set $path $value" "$file" 2>/dev/null \
    #     || $plistPal -c "Add $path $type $value" "$file"
    # }
    # upsert ":CBUser-$userID:CBColorAdaptationEnabled" bool "0" "$configRoot"
    # upsert ":DisplayPreferences:$displayID:AutoBrightnessEnable" bool "false" "$configRoot"
    killall cfprefsd
    killall corebrightnessd

    # Activate system settings
    sudo -u ${config.system.primaryUser} /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
    killall cfprefsd

    ## WORKAROUND: yabai doesn't load scripting additions automatically
    yabai_output="$(${pkgs.yabai}/bin/yabai --load-sa 2>&1)" || {
      echo "$yabai_output"
    }
  '';

  # Set Git commit hash for darwin-version.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";
}
