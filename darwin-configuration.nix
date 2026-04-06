{
  self,
  pkgs,
  config,
  ...
}:
let
  hotCorners = {
    Disabled = 1;
    Mission_Control = 2;
    Application_Windows = 3;
    Desktop = 4;
    Start_Screen_Saver = 5;
    Disable_Screen_Saver = 6;
    Dashboard = 7;
    Put_Display_to_Sleep = 10;
    Launchpad = 11;
    Notification_Center = 12;
    Lock_Screen = 13;
    Quick_Note = 14;
  };
in
{
  imports = [
    ./modules/constants
  ];

  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = with pkgs; [
  ];

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Enable alternative shell support in nix-darwin.
  # programs.fish.enable = true;

  system.primaryUser = "${config.username}";

  # Set Git commit hash for darwin-version.
  system.configurationRevision = self.rev or self.dirtyRev or null;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 5;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.defaults = {
    CustomSystemPreferences = {
    };

    CustomUserPreferences = {
      # NOTE: Replacement for "system.defaults.trackpad.TrackpadRightClick"
      "com.apple.AppleMultitouchTrackpad" = {
        TrackpadCornerSecondaryClick = 2;
        TrackpadRightClick = 0;
      };
    };

    NSGlobalDomain = {
      AppleICUForce24HourTime = true;
    };

    controlcenter = {
      BatteryShowPercentage = true;
    };

    dock = {
      # Mission Control: Group windows by application
      expose-group-apps = true;

      # Magnification of Dock icons
      largesize = 64;
      launchanim = true;
      magnification = true;
      mineffect = "genie";
      minimize-to-application = true;

      persistent-apps = [
        "/System/Applications/Launchpad.app"
        "/Applications/Safari.app"
        "/System/Applications/Mail.app"
        "/System/Applications/Messages.app"
        "/System/Applications/FaceTime.app"
        "/Applications/WhatsApp.app"
        "/System/Applications/Calendar.app"
        "/System/Applications/Notes.app"
        "/System/Applications/Reminders.app"
        "/Applications/Pages.app"
        "/Applications/Numbers.app"
        "/Applications/Keynote.app"
        "/System/Applications/Utilities/Terminal.app"
        "/Applications/iTerm.app"
        "/Applications/Ghostty.app"
        "/System/Applications/System Settings.app"
        "/System/Applications/Utilities/Activity Monitor.app"
        "/System/Applications/iPhone Mirroring.app"
      ];

      # Dock size
      tilesize = 32;

      # Hot Corners
      wvous-bl-corner = hotCorners.Start_Screen_Saver;
      wvous-br-corner = hotCorners.Desktop;
      wvous-tl-corner = hotCorners.Disabled;
      wvous-tr-corner = hotCorners.Notification_Center;
    };

    finder = {
      # Finder: Show path bar
      ShowPathbar = true;

      # Finder: Keep folders on top
      _FXSortFoldersFirst = false;

      # Change the default finder view.
      # “icnv” = Icon view, “Nlsv” = List view, “clmv” = Column View, “Flwv” = Gallery View.
      # The default is icnv.
      FXPreferredViewStyle = "Nlsv";
    };

    menuExtraClock = {
      Show24Hour = true;
      ShowAMPM = false;

      # Options:
      # 0: When space allows
      # 1: Always
      # 2: Never
      ShowDate = 0;
      ShowDayOfWeek = true;
    };

    trackpad = {
      Clicking = true;
    };
  };
}
