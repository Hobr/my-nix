{ config, lib, ... }:
let
  inherit (config.meta) user;

  mkLoginBox = output: {
    box_height = 196.0;
    box_width = 810.0;
    cx = 1280.0;
    cy = 1258.0;
    inherit output;
    placement_height = 1440.0;
    placement_width = 2560.0;
    rotation = 0.0;
    type = "login_box";

    settings = {
      background_color = "surface_container";
      background_opacity = 0.88;
      background_radius = 12.0;
      center_password_text = false;
      input_opacity = 1.0;
      input_radius = 6.0;
      layout = "regular";
      show_caps_lock = true;
      show_keyboard_layout = true;
      show_login_button = true;
      show_media = true;
      show_media_controls = true;
      show_password_reveal = true;
      show_session_buttons = true;
      show_unlock_hint = true;
      show_weather = true;
    };
  };
in
{
  flake.modules.nixos.noctalia =
    { pkgs, ... }:
    {
      xdg.sounds.enable = true;

      xdg.portal = {
        extraPortals = [ pkgs.luciole ];
        config.common."org.freedesktop.impl.portal.FileChooser" = [ "luciole" ];
      };

      services.displayManager.noctalia-greeter = {
        enable = true;
        passwordlessSyncUsers = [ user ];
      };

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/noctalia-greeter";
          user = "greeter";
          group = "greeter";
          mode = "0750";
        }
      ];
    };

  flake.modules.homeManager.noctalia = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;

      settings = {
        audio.spectrum_frame_rate = 120;

        bar.default = {
          background_opacity = 0.9;
          capsule = true;
          contact_shadow = true;
          layer = "auto";
          margin_edge = 10;
          margin_ends = 500;
          padding = 15;
          radius = 15;
          radius_top_left = 11;
          radius_top_right = 11;
          reserve_space = false;
          smart_auto_hide = true;
          thickness = 40;
          start = [
            "battery"
            "brightness"
            "network"
            "network_rx"
            "network_tx"
          ];
          end = [
            "tray"
            "volume"
            "bluetooth"
            "session"
          ];
        };

        desktop_widgets = {
          schema_version = 2;
          widget_order = [
            "desktop-widget-0000000000000001"
            "desktop-widget-0000000000000002"
            "desktop-widget-0000000000000003"
          ];

          grid = {
            cell_size = 24;
            major_interval = 4;
            visible = true;
          };

          widget = {
            desktop-widget-0000000000000001 = {
              box_height = 0.0;
              box_width = 0.0;
              cx = 200.0;
              cy = 143.75;
              output = "eDP-1";
              placement_height = 1440.0;
              placement_width = 2560.0;
              rotation = 0.0;
              type = "clock";
            };

            desktop-widget-0000000000000002 = {
              box_height = 0.0;
              box_width = 0.0;
              cx = 2360.0;
              cy = 192.0;
              output = "eDP-1";
              placement_height = 1440.0;
              placement_width = 2560.0;
              rotation = 0.0;
              type = "fancy_audio_visualizer";
              settings.background = false;
            };

            desktop-widget-0000000000000003 = {
              box_height = 0.0;
              box_width = 0.0;
              cx = 388.0;
              cy = 1171.0;
              output = "eDP-1";
              placement_height = 1440.0;
              placement_width = 2560.0;
              rotation = 0.0;
              type = "calendar";
            };
          };
        };

        dock = {
          active_monitor_only = true;
          auto_hide_reveal_delay_ms = 100;
          background_opacity = lib.mkForce 0.25;
          enabled = false;
          icon_shadow = true;
          launcher_position = "start";
          reserve_space = false;
          show_dots = true;
          smart_auto_hide = true;
        };

        hot_corners = {
          delay_ms = 250;
          enabled = true;
          bottom_left.action = "window_switcher";
          top_left.action = "launcher";
          top_right.action = "control_center";
        };

        lockscreen = {
          blur_intensity = 0.75;
          tint_intensity = 0.5;
        };

        lockscreen_widgets = {
          enabled = false;
          schema_version = 2;
          widget_order = [
            "lockscreen-login-box@eDP-1"
            "lockscreen-login-box@HDMI-A-1"
          ];

          grid = {
            cell_size = 16;
            major_interval = 4;
            visible = true;
          };

          widget = {
            "lockscreen-login-box@eDP-1" = mkLoginBox "eDP-1";
            "lockscreen-login-box@HDMI-A-1" = mkLoginBox "HDMI-A-1";
          };
        };

        shell = {
          screen_time_enabled = true;
          settings_expand_all_groups = true;
          settings_show_advanced = false;
          settings_window_translucent = true;
          telemetry_enabled = false;

          launcher = {
            app_grid = true;
            category_icons_only = true;
            layout = "simple";
            show_app_actions = true;
          };

          panel = {
            session_placement = "floating";
            session_position = "center";
            transparency_mode = "glass";
            wallpaper_placement = "floating";
          };

          screen_corners = {
            enabled = true;
            size = 25;
          };

          session.actions = [
            {
              action = "lock";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "1";
              variant = "default";
            }
            {
              action = "logout";
              countdown_seconds = 0.0;
              enabled = false;
              shortcut = "2";
              variant = "default";
            }
            {
              action = "reboot";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "4";
              variant = "default";
            }
            {
              action = "shutdown";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "5";
              variant = "destructive";
            }
          ];
        };

        theme.templates = {
          enable_builtin_templates = false;
          enable_community_templates = false;
        };

        wallpaper.transition_on_startup = true;

        weather.enabled = false;
      };
    };
  };
}
