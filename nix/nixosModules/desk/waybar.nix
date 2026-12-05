{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.sys.desk.waybar;
  user = config.sys.user.name;
  hmCfg = config.home-manager.users.${user};
in
{
  options.sys.desk.waybar.enable = mkEnableOption "enable";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.waybar = {
        enable = true;

        systemd = {
          enable = true;
          targets = [ hmCfg.wayland.systemd.target ];
        };

        settings.mainBar = {
          position = "top";
          layer = "top";
          margin-top = 5;
          margin-bottom = 0;
          margin-left = 15;
          margin-right = 15;

          modules-left = [
            "hyprland/workspaces"
          ];
          modules-center = [
            "clock"
          ];
          modules-right = [
            "tray"
            "cpu"
            "memory"
            "disk"
            "pulseaudio"
            "bluetooth"
            "network"
            "battery"
          ];

          clock = {
            format = "{:%H:%M}";
            tooltip = true;
            tooltip-format = ''
              <big>{:%Y %B}</big>
              <tt><small>{calendar}</small></tt>'';
            format-alt = "{:%d/%m}";
          };

          "hyprland/workspaces" = {
            active-only = false;
            sort-by = "number";
            format = "{icon}";
            on-click = "activate";
            on-scroll-up = "hyprctl dispatch workspace e+1";
            on-scroll-down = "hyprctl dispatch workspace e-1";
            format-icons = {
              "1" = "󰈹";
              "2" = "";
              "3" = "󰘙";
              "4" = "󰙯";
              "5" = "";
              "6" = "";
              urgent = "";
              default = "";
            };

            persistent-workspaces = {
              "1" = [ ];
              "2" = [ ];
              "3" = [ ];
              "4" = [ ];
              "5" = [ ];
            };
          };

          memory = {
            format = "󰟜 {}%";
            format-alt = "󰟜 {used} GiB"; # 
            interval = 5;
          };

          cpu = {
            format = "  {usage}%";
            format-alt = "  {avg_frequency} GHz";
            interval = 5;
          };

          disk = {
            # path = "/";
            format = "󰋊 {percentage_used}%";
            interval = 60;
          };

          network = {
            format-wifi = "  {signalStrength}%";
            format-ethernet = "󰀂 ";
            format-linked = "{ifname} (No IP)";
            format-disconnected = "󰖪 ";
            format-alt = "󰇚 {bandwidthDownBytes} 󰕒 {bandwidthUpBytes}";
            tooltip-format = "Connected to {essid} {ifname} via {gwaddr}";
            tooltip-format-wifi = "{essid} ({signalStrength}%)\n{ifname}: {ipaddr}/{cidr}\n󰇚 {bandwidthDownBytes} 󰕒 {bandwidthUpBytes}";
            tooltip-format-ethernet = "{ifname}: {ipaddr}/{cidr}\n󰇚 {bandwidthDownBytes} 󰕒 {bandwidthUpBytes}";
            on-click-right = "ghostty -e nmtui";
          };

          tray = {
            icon-size = 20;
            spacing = 8;
          };

          pulseaudio = {
            format = "{icon} {volume}%";
            format-muted = "󰖁 ";
            format-icons = {
              headphone = " ";
              default = [
                " "
                " "
                " "
              ];
            };
            scroll-step = 3;
            on-click = "pamixer -t";
            on-click-right = "pavucontrol";
          };

          bluetooth = {
            format = "󰂯";
            format-disabled = "󰂲";
            format-off = "󰂲";
            format-connected = "󰂱 {num_connections}";
            tooltip-format = "{controller_alias}\t{controller_address}";
            tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{device_enumerate}";
            tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
            on-click = "overskride";
          };

          battery = {
            bat = "BAT0";
            adapter = "AC0";
            states = {
              warning = 30;
              critical = 15;
            };
            format = "{icon} {capacity}%";
            format-charging = "󰂄 {capacity}%";
            format-plugged = " {capacity}%";
            format-alt = "{icon} {time}";
            format-icons = [
              "󰁺"
              "󰁻"
              "󰁼"
              "󰁽"
              "󰁾"
              "󰁿"
              "󰂀"
              "󰂁"
              "󰂂"
              "󰁹"
            ];
          };
        };
      };
    };
  };
}
