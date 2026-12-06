{
  pkgs,
  config,
  username,
  ...
}:
{
  # keep-sorted start block=yes
  dconf = {
    enable = true;
    settings = {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
      };
    };
  };
  gtk = {
    # keep-sorted start block=yes
    enable = true;
    font = {
      package = pkgs.ibm-plex;
      name = "IBM Plex Sans";
    };
    gtk2 = {
      extraConfig = ''
        gtk-application-prefer-dark-theme = 0
        gtk-enable-primary-paste = 0
        gtk-im-module = "fcitx"
      '';
    };
    gtk3 = {
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
        gtk-enable-primary-paste = false;
        gtk-im-module = "fcitx";
      };
      extraCss = ''
        @import url("noctalia.css");
      '';
    };
    gtk4 = {
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
        gtk-enable-primary-paste = false;
        gtk-im-module = "fcitx";
      };
      extraCss = ''
        @import url("noctalia.css");
      '';
    };
    iconTheme = {
      package = pkgs.tela-icon-theme;
      name = "Tela-blue-dark";
    };
    theme = {
      package = pkgs.adw-gtk3;
      name = "adw-gtk3-dark";
    };
    # keep-sorted end
  };
  home = {
    homeDirectory = "/home/${username}";
    file = {
      ".pki/nssdb/pkcs11.txt" = {
        text = "library=
name=NSS Internal PKCS #11 Module
parameters=configdir='sql:${config.home.homeDirectory}/.pki/nssdb' certPrefix='' keyPrefix='' secmod='secmod.db' flags=optimizeSpace updatedir='' updateCertPrefix='' updateKeyPrefix='' updateid='' updateTokenDescription=''
NSS=Flags=internal,critical trustOrder=75 cipherOrder=100 slotParams=(1={slotFlags=[ECC,RSA,DSA,DH,RC2,RC4,DES,RANDOM,SHA1,MD5,MD2,SSL,TLS,AES,Camellia,SEED,SHA256,SHA512] askpw=any timeout=30})

library=${pkgs.p11-kit}/lib/p11-kit-proxy.so
name=p11-kit-proxy\n";
      };
    };
    pointerCursor = {
      enable = true;
      name = "macOS";
      size = 22;
      gtk = {
        enable = true;
      };
      x11 = {
        enable = true;
        defaultCursor = "left_ptr";
      };
      package = pkgs.apple-cursor;
    };
  };
  i18n = {
    inputMethod = {
      type = "fcitx5";
      enable = true;
      fcitx5 = {
        addons = with pkgs; [
          fcitx5-gtk
          fcitx5-skk
        ];
      };
    };
  };
  qt = {
    enable = true;
    qt6ctSettings = {
      Appearance = {
        color_scheme_path = "${config.xdg.configHome}/qt6ct/colors/noctalia.conf";
        custom_palette = true;
        standard_dialogs = "default";
        style = "Fusion";
      };
    };
    platformTheme = {
      name = "qt6ct";
      package = pkgs.qt6Packages.qt6ct;
    };
  };
  services = {
    picom = {
      enable = false;
      backend = "glx";
      vSync = true;
      settings = {
        glx-no-stencil = true;
        xrender-sync-fence = true;
        unredir-if-possible = false;
        refresh-rate = 0;
      };
    };
    random-background = {
      enable = true;
      imageDirectory = "%h/backgrounds";
    };
  };
  xdg = {
    autostart = {
      enable = true;
      entries = [
        "${config.programs.discord.package}/share/applications/discord.desktop"
        "${pkgs.slack}/share/applications/slack.desktop"
      ];
      readOnly = true;
    };
    userDirs = {
      enable = true;
    };
    configFile = {
      "easyeffects/output/Happy_your_Life_+_Downmix_to_mono.json" = {
        source = ./config/easyeffects/Happy_your_Life_+_Downmix_to_mono.json;
      };
      "libskk" = {
        source = ./config/libskk;
      };
      "niri/config.kdl" = {
        source = ./config/niri/config.kdl;
      };
    };
  };
  # keep-sorted end
}
