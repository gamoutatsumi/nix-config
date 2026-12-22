{ pkgs, ... }: {
  # keep-sorted start block=yes
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
    };
    taps = [
      {
        name = "abue-ammar/tinycast";
        trusted = true;
      }
      {
        name = "thaw-app/tap";
        trusted = true;
      }
    ];
    casks = [
      # keep-sorted start
      "chatgpt"
      "claude"
      "discord"
      "herdr-app"
      "karabiner-elements"
      "macskk"
      "obsidian"
      "thaw-app/tap/thaw@2"
      "tinycast"
      "vivaldi"
      # keep-sorted end
    ];
    masApps = {
      Bitwarden = 1352778147;
      "Slack for Desktop" = 803453959;
      Velja = 1607635845;
    };
  };
  launchd = {
    daemons = {
      "limits.maxfile" = {
        serviceConfig = {
          Label = "limits.maxfile";
          ProgramArguments = [
            "/bin/launchctl"
            "limit"
            "maxfiles"
            "524288"
            "524288"
          ];
          RunAtLoad = true;
          ServiceIPC = false;
        };
      };
      "limits.maxproc" = {
        serviceConfig = {
          Label = "limits.maxproc";
          ProgramArguments = [
            "/bin/launchctl"
            "limit"
            "maxproc"
            "2048"
            "2048"
          ];
          RunAtLoad = true;
          ServiceIPC = false;
        };
      };
    };
  };
  nix = {
    settings = {
      trusted-users = [ "@admin" ];
      extra-platforms = [
        "aarch64-linux"
        "x86_64-linux"
      ];
    };
    linux-builder = {
      enable = false;
      ephemeral = true;
      package = pkgs.darwin.linux-builder-vz;
      systems = [
        "aarch64-linux"
        "x86_64-linux"
      ];
    };
    extraOptions = ''
      build-users-group = nixbld
      bash-prompt-prefix = (nix:$name)\040
      extra-nix-path = nixpkgs=flake:nixpkgs
    '';
  };
  programs = {
    gnupg = {
      agent = {
        enable = true;
        enableSSHSupport = true;
      };
    };
  };
  security = {
    pam = {
      services = {
        sudo_local = {
          enable = true;
          touchIdAuth = true;
          reattach = true;
        };
      };
    };
  };
  # keep-sorted end
}
