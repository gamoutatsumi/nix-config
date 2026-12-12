{ pkgs, ... }:
let
  atri_wp = pkgs.fetchurl {
    url = "https://atri-mdm.com/assets/img/special/present/wp_ATRI.jpg";
    sha256 = "069z1m3664xaciw9hhpqzsa5x5k802fpk9wxbkjxz4chmjnazzfj";
  };
in
{
  programs = {
    noctalia = {
      enable = true;
      systemd = {
        enable = true;
      };
      settings = {
        theme = {
          mode = "dark";
          shell_mode = "follow";
          source = "wallpaper";
          templates = {
            enable_builtin_templates = true;
            builtin_ids = [
              "gtk3"
              "gtk4"
              "luciole"
              "niri"
              "qt"
              "fcitx5"
              "obs"
              "gimp"
            ];
          };
        };
        backdrop = {
          enabled = true;
        };
        widget = {
          clock = {
            format = "{:%m/%d (%a) %H:%M}";
          };
        };
        bar = {
          default = {
            background_opacity = 0.0;
            compositor_blur = false;
            shadow = false;
            capsule = true;
            margin_ends = 0;
          };
        };
        location = {
          auto_locate = true;
        };
        lockscreen = {
          enabled = true;
          lock_before_suspend = true;
          dnd = false;
          fingerprint = true;
        };
        calendar = {
          enabled = true;
          account = {
            personal_google = {
              type = "google";
              name = "personal";
              calendars = [ ];
            };
          };
        };
        idle = {
          behavior_order = [
            "lock"
            "screen-off"
            "suspend"
          ];
          pre_action_fade_seconds = 2.0;
          behavior = {
            lock = {
              timeout = 600;
              action = "lock";
              enabled = true;
            };
            screen-off = {
              timeout = 600;
              action = "screen_off";
              enabled = true;
            };
            suspend = {
              timeout = 900;
              action = "lock_and_suspend";
              enabled = false;
            };
          };
        };
        wallpaper = {
          enabled = true;
          fill_mode = "fit";
          default = {
            path = "${atri_wp}";
          };
        };
        shell = {
          launcher = {
            layout = "full";
            show_session_button = false;
          };
          greeter_sync = {
            auto_sync = true;
          };
          polkit_agent = true;
          launch_apps_as_systemd_services = true;
        };
      };
    };
  };
  i18n = {
    inputMethod = {
      fcitx5 = {
        waylandFrontend = true;
      };
    };
  };
}
