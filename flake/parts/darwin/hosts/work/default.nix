{
  username,
  hostname,
  inputs,
  pkgs,
  ...
}:
{
  services = {
    darwin-vz = {
      enable = false;
      cores = 6;
      memory = 8192;
      diskSize = "50G";
      rosetta = true;
      idleTimeout = 180;
      kernelPath = "${inputs.darwin-vz-nix.packages.aarch64-linux.guest-kernel}/Image";
      initrdPath = "${inputs.darwin-vz-nix.packages.aarch64-linux.guest-initrd}/initrd";
      systemPath = "${inputs.darwin-vz-nix.packages.aarch64-linux.guest-system}";
    };
  };
  system = {
    stateVersion = 7;
    primaryUser = username;
    defaults = {
      menuExtraClock = {
        Show24Hour = true;
      };
      WindowManager = {
        GloballyEnabled = false;
      };
      NSGlobalDomain = {
        _HIHideMenuBar = false;
        AppleICUForce24HourTime = true;
        AppleInterfaceStyle = "Dark";
        AppleIconAppearanceTheme = "RegularAutomatic";
        "com.apple.keyboard.fnState" = true;
      };
      CustomSystemPreferences = {
        NSGlobalDomain = {
          AppleMenuBarVisibleInFullscreen = true;
        };
      };
      finder = {
        AppleShowAllExtensions = true;
        AppleShowAllFiles = true;
        CreateDesktop = true;
        FXEnableExtensionChangeWarning = false;
        ShowPathbar = true;
        ShowStatusBar = true;
      };
      dock = {
        autohide = true;
        show-recents = true;
        magnification = false;
        orientation = "bottom";
      };
    };
  };
  networking = {
    hostName = hostname;
  };
  nixpkgs = {
    hostPlatform = "aarch64-darwin";
  };
  users = {
    users = {
      ${username} = {
        home = "/Users/${username}";
        shell = pkgs.zsh;
      };
    };
  };
}
