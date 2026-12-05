{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.home.desktop.waybar;
in
{
  options.home.desktop.waybar.enable = mkEnableOption "enable";

  config = mkIf cfg.enable {
    programs.waybar = {
      enable = true;

      systemd = {
        enable = true;
        targets = [ config.wayland.systemd.target ];
      };

      settings.mainBar = {
        position = "top";
        layer = "top";
        height = 5;
        margin-top = 5;
        margin-bottom = 0;
        margin-left = 500;
        margin-right = 500;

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
          disable-scroll = true;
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
          interval = 2;
        };

        cpu = {
          format = "  {usage}%";
          format-alt = "  {avg_frequency} GHz";
          interval = 2;
        };

        disk = {
          # path = "/";
          format = "󰋊 {percentage_used}%";
          interval = 60;
        };

        network = {
          format-wifi = "  {signalStrength}%";
          format-ethernet = "󰀂 ";
          tooltip-format = "Connected to {essid} {ifname} via {gwaddr}";
          format-linked = "{ifname} (No IP)";
          format-disconnected = "󰖪 ";
        };

        tray = {
          icon-size = 20;
          spacing = 8;
        };

        pulseaudio = {
          format = "{icon} {volume}%";
          format-muted = "󰖁 ";
          format-icons = {
            default = [ " " ];
          };
          scroll-step = 3;
          on-click = "pamixer -t";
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
      };
    };

    # 状态栏
    services.network-manager-applet.enable = true;
  };
}
