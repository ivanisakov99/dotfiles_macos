{
  self,
  pkgs,
  config,
  ...
}:
let
  hotCorners = {
    # Hot Corners:
    # * 1: Disabled
    disabled = 1;
    # * 2: Mission Control
    missionControl = 2;
    # * 3: Application Windows
    applicationWindows = 3;
    # * 4: Desktop
    desktop = 4;
    # * 5: Start Screen Saver
    startScreenSaver = 5;
    # * 6: Disable Screen Saver
    disableScreenSaver = 6;
    # * 7: Dashboard
    dashboard = 7;
    # * 10: Put Display to Sleep
    putDisplayToSleep = 10;
    # * 11: Launchpad
    launchpad = 11;
    # * 12: Notification Centre
    notificationCentre = 12;
    # * 13: Lock Screen
    lockScreen = 13;
    # * 14: Quick Note
    quickNote = 14;
  };
in
{
  imports = [
    ./modules/constants
  ];

  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = with pkgs; [
  ];

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Enable alternative shell support in nix-darwin.
  # programs.fish.enable = true;

  # Postpone compinit as $fpath gets modified later
  programs.zsh.enableGlobalCompInit = false;
  # And init bashcompinit later, as it needs to be invoked after compinit
  programs.zsh.enableBashCompletion = false;

  system.primaryUser = "${config.username}";

  # Set Git commit hash for darwin-version.
  system.configurationRevision = self.rev or self.dirtyRev or null;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 5;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.activationScripts.applications.text =
    let
      env = pkgs.buildEnv {
        name = "system-applications";
        paths = config.environment.systemPackages;
        pathsToLink = [ "/Applications" ];
      };
    in
    pkgs.lib.mkForce # Bash
      ''
        # Set up applications.
        echo "Setting up /Applications..." >&2

        rm -rf /Applications/Nix\ Apps
        mkdir -p /Applications/Nix\ Apps
        find ${env}/Applications -maxdepth 1 -type l -exec readlink '{}' + |
        while read -r src; do
          app_name=$(basename "$src")
          echo "copying $src" >&2
          ${pkgs.mkalias}/bin/mkalias "$src" "/Applications/Nix Apps/$app_name"
        done
      '';

  system.defaults = {

    ".GlobalPreferences" = {
      "com.apple.mouse.scaling" = 1.5;
    };

    ActivityMonitor = {
      IconType = 6;
    };

    CustomSystemPreferences = {
    };

    CustomUserPreferences = {
    };

    NSGlobalDomain = {
      AppleEnableMouseSwipeNavigateWithScrolls = true;
      AppleEnableSwipeNavigateWithScrolls = true;

      AppleICUForce24HourTime = true;
      AppleInterfaceStyleSwitchesAutomatically = true;
      AppleMeasurementUnits = "Centimeters";
      AppleMetricUnits = 1;
      AppleTemperatureUnit = "Celsius";

      "com.apple.sound.beep.feedback" = 1;
    };

    controlcenter = {
      BatteryShowPercentage = true;
    };

    dock = {
      enable-spring-load-actions-on-all-items = true;

      # Mission Control: Group windows by application
      expose-group-apps = true;

      # Magnification of Dock icons
      largesize = 64;
      launchanim = true;
      magnification = true;
      mineffect = "genie";
      minimize-to-application = true;

      # Mission Control: Do not rearrange Spaces
      mru-spaces = false;

      persistent-apps = [
        "/System/Applications/Apps.app"
        "/Applications/Safari.app"
        "/System/Applications/Mail.app"
        "/System/Applications/Messages.app"
        "/System/Applications/FaceTime.app"
        "/Applications/WhatsApp.app"
        "/Applications/Slack.app"
        "/System/Applications/Calendar.app"
        "/System/Applications/Notes.app"
        "/System/Applications/Reminders.app"
        "/Applications/Pages Creator Studio.app"
        "/Applications/Numbers Creator Studio.app"
        "/Applications/Keynote Creator Studio.app"
        "/Applications/Ghostty.app"
        "/System/Applications/System Settings.app"
        "/System/Applications/Utilities/Activity Monitor.app"
        "/System/Applications/iPhone Mirroring.app"
      ];

      show-process-indicators = true;
      show-recents = true;

      showAppExposeGestureEnabled = true;
      showDesktopGestureEnabled = true;
      showMissionControlGestureEnabled = true;

      # Dock size
      tilesize = 32;

      # Hot Corners
      wvous-bl-corner = hotCorners.startScreenSaver;
      wvous-br-corner = hotCorners.desktop;
      wvous-tl-corner = hotCorners.disabled;
      wvous-tr-corner = hotCorners.notificationCentre;
    };

    finder = {
      FXDefaultSearchScope = "SCcf";

      # Change the default finder view.
      # “icnv” = Icon view, “Nlsv” = List view, “clmv” = Column View, “Flwv” = Gallery View.
      # The default is icnv.
      FXPreferredViewStyle = "Nlsv";

      NewWindowTarget = "Documents";

      # Finder: Show path bar
      ShowPathbar = true;

      ShowStatusBar = true;

      _FXEnableColumnAutoSizing = true;

      # Finder: Keep folders on top
      _FXSortFoldersFirst = false;
    };

    magicmouse = {
      MouseButtonMode = "TwoButton";
    };

    menuExtraClock = {
      Show24Hour = true;

      # Options:
      # 0: When space allows
      # 1: Always
      # 2: Never
      ShowDate = 0;
      ShowDayOfWeek = true;
    };

    trackpad = {
      Clicking = true;
      TrackpadCornerSecondaryClick = 2;

      TrackpadTwoFingerFromRightEdgeSwipeGesture = 3;
    };
  };
}
