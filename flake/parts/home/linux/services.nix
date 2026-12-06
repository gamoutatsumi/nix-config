{
  pkgs,
  nixosConfig,
  lib,
  osConfig,
  config,
  ...
}:
{
  services = {
    # keep-sorted start block=yes
    blueman-applet = {
      inherit (nixosConfig.services.blueman) enable;
    };
    cliphist = {
      enable = true;
    };
    emacs = {
      enable = false;
      client = {
        enable = true;
      };
    };
    gnome-keyring = {
      enable = true;
    };
    gpg-agent = {
      pinentry = {
        package = pkgs.pinentry-gnome3;
      };
    };
    kanshi = {
      enable = true;
      settings = [
        {
          output = {
            criteria = "Eizo Nanao Corporation EV2795 44888121";
            alias = "MAIN";
          };
        }
        {
          output = {
            criteria = "I-O Data Device Inc LCD-MF225X G6PF030312R7";
            alias = "SIDE";
            position = "0,0";
          };
        }
        {
          profile = {
            name = "dual-monitor";
            outputs = [
              {
                criteria = "$MAIN";
                status = "enable";
              }
              {
                criteria = "$SIDE";
                status = "enable";
              }
            ];
            exec = [
              ''${lib.getExe osConfig.programs.niri.package} msg action move-workspace-to-monitor --reference chat "I-O Data Device Inc LCD-MF225X G6PF030312R7"''
              ''${lib.getExe osConfig.programs.niri.package} msg action focus-monitor "Eizo Nanao Corporation EV2795 44888121"''
            ];
          };
        }
        {
          profile = {
            name = "docked";
            outputs = [
              {
                criteria = "$MAIN";
                status = "enable";
              }
              {
                criteria = "$SIDE";
                status = "enable";
              }
              {
                criteria = "eDP-1";
                status = "disable";
              }
            ];
            exec = [
              ''${lib.getExe osConfig.programs.niri.package} msg action move-workspace-to-monitor --reference chat "I-O Data Device Inc LCD-MF225X G6PF030312R7"''
              ''${lib.getExe osConfig.programs.niri.package} msg action focus-monitor "Eizo Nanao Corporation EV2795 44888121"''
            ];
          };
        }
      ];
    };
    mako = {
      enable = false;
      settings = {
        default-timeout = 5000;
      };
    };
    mpd = {
      enable = true;
      package = pkgs.mpd.overrideAttrs (
        _: prev: {
          buildInputs = prev.buildInputs ++ [ pkgs.wavpack ];
          nativeBuildInputs = prev.nativeBuildInputs ++ [ pkgs.wavpack ];
          mesonFlags = prev.mesonFlags ++ [ "-Dwavpack=enabled" ];
        }
      );
      extraConfig = ''
        playlist_plugin {
        name "cue"
        enabled "false"
        }
        audio_output {
        type "pipewire"
        name "PipeWire Sound Server"
        }
      '';
    };
    mpd-discord-rpc = {
      enable = false;
      settings = {
        format = {
          large_image = "";
          small_image = "";
        };
      };
    };
    mpdris2-rs = {
      enable = true;
      host = "${config.services.mpd.network.listenAddress}:${toString config.services.mpd.network.port}";
    };
    mpris-proxy = {
      enable = true;
    };
    network-manager-applet = {
      inherit (nixosConfig.networking.networkmanager) enable;
    };
    playerctld = {
      enable = true;
    };
    screen-locker = {
      enable = false;
      lockCmd = "${lib.getExe' pkgs.systemd "loginctl"} lock-sessions";
      xautolock = {
        enable = false;
      };
    };
    # keep-sorted end
  };
}
