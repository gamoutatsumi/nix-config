{
  upkgs,
  pkgs,
  lib,
  config,
  inputs',
  ...
}:
let
  inherit ((pkgs.callPackage ../../../../_sources/generated.nix { })) jdim;
in
{
  home = {
    packages =
      with pkgs;
      [
        # keep-sorted start
        chntpw
        gcr_4
        kdePackages.kcachegrind
        ledger-live-desktop
        lssecret
        pavucontrol
        playerctl
        seahorse
        slack
        tor-browser
        vlc
        winetricks
        wl-clipboard
        zoom-us
        # keep-sorted end
        (stdenv.mkDerivation {
          inherit (jdim) src version pname;
          mesonFlags = [
            "-Dmigemo=enabled"
            "-Dmigemodict=${pkgs.cmigemo}/share/migemo/utf-8/migemo-dict"
          ];
          nativeBuildInputs = with pkgs; [
            gtest
            cmigemo
            gtkmm3
            gnutls
            meson
            ninja
            libxcrypt
            cmake
            pkg-config
          ];
        })
        (wineWow64Packages.stable.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [
            (pkgs.fetchurl {
              url = "https://raw.githubusercontent.com/fitudao3788/wine-patches/refs/heads/wine-11.0/patch/softdenchi-fixes.patch";
              sha256 = "0c8ih7p80ci69s68phzgq6bq80i475rwvd7rr0qq3l9svci5l453";
            })
          ];
        }))
      ]
      ++ (with upkgs; [
        agenix-rekey
        esphome
        obsidian
        xwayland-satellite
        (vivaldi.override {
          enableWidevine = true;
          proprietaryCodecs = true;
          inherit (upkgs) widevine-cdm;
          commandLineArgs = "--force-dark-mode --password-store=gnome-libsecret";
        })
      ]);
  };
  programs = {
    # keep-sorted start block=yes
    alacritty = {
      settings = {
        font = {
          size = 11.5;
        };
        window = {
          opacity = 0.9;
          decorations = "none";
        };
      };
    };
    discord = {
      enable = true;
      settings = {
        DANGEROUS_ENABLE_DEVTOOLS_ONLY_ENABLE_IF_YOU_KNOW_WHAT_YOURE_DOING = false;
        SKIP_HOST_UPDATE = true;
        SKIP_MODULE_UPDATE = true;
      };
    };
    ghostty = {
      package = upkgs.ghostty;
      systemd = {
        enable = true;
      };
    };
    lutris = {
      enable = true;
      defaultWinePackage = pkgs.proton-ge-bin;
      protonPackages = with pkgs; [
        proton-ge-bin
      ];
      winePackages = with pkgs; [
        wineWow64Packages.full
      ];
    };
    mpv = {
      enable = true;
      package = upkgs.mpv;
      config = {
        "sub-auto" = "fuzzy";
        "sub-font" = "IBM Plex Sans JP";
        "sub-bold" = true;
        "profile" = "gpu-hq";
        "vo" = "gpu";
        "slang" = "jp,ja,japanese,jpn";
      };
    };
    ncmpcpp = {
      enable = true;
      settings = {
        media_library_primary_tag = "album_artist";
        execute_on_song_change = ''${lib.getExe' pkgs.libnotify "notify-send"} "Now Playing" "$(${lib.getExe pkgs.mpc} --format '%title% \n %artist% - %album%' current)"'';
      };
      bindings = [
        {
          key = "j";
          command = "scroll_down";
        }
        {
          key = "k";
          command = "scroll_up";
        }
        {
          key = "h";
          command = "previous_column";
        }
        {
          key = "l";
          command = "next_column";
        }
      ];
    };
    rbw = {
      settings = {
        pinentry = pkgs.pinentry-gnome3;
      };
    };
    rofi =
      let
        powermenu = pkgs.writeShellScript "rofi-power-menu" (builtins.readFile ./config/rofi/powermenu.sh);
      in
      {
        enable = false;
        package = upkgs.rofi;
        settings = {
          font = "IBM Plex Sans JP 14";
          location = 0;
          modi = "drun,power-menu:${powermenu}";
          kb-cancel = "Escape";
          kb-mode-previous = "Shift+Tab";
          kb-mode-next = "Tab";
          kb-element-next = "";
          show-icons = true;
          sidebar-mode = true;
          icon-theme = config.gtk.iconTheme.name;
        };
        theme = "Arc-Dark";
      };
    zsh = {
      shellAliases = {
        pbcopy = "xsel --clipboard --input";
        open = "xdg-open";
      };
    };
    swaylock = {
      enable = true;
    };
    obs-studio = {
      enable = false;
    };
    firefox = {
      enable = true;
      package = upkgs.firefox;
    };
    opencode = {
      enable = true;
      package = inputs'.llm-agents.packages.opencode;
      tui = {
        theme = "opencode";
      };
      settings = {
        model = "zai/glm-5.2";
        autoshare = false;
        autoupdate = false;
      };
    };
    # keep-sorted end
  };
}
