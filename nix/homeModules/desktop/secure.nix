{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.home.desktop.secure;
  lockKeyring = "${pkgs.dbus}/bin/dbus-send --session --dest=org.freedesktop.secrets --type=method_call /org/freedesktop/secrets org.freedesktop.Secret.Service.Lock array:objpath:/org/freedesktop/secrets/collection/login || true";
in
{
  options.home.desktop.secure = {
    lock = mkEnableOption "lock";
    logout = mkEnableOption "logout";
  };

  config = {
    # 锁屏
    programs.swaylock = {
      enable = cfg.lock;
      package = pkgs.swaylock-effects;

      settings = {
        screenshots = true;
        clock = true;
        fade-in = 0.2;

        indicator = true;
        indicator-radius = 100;
        indicator-thickness = 7;
      };
    };

    # 关机
    programs.wlogout = {
      enable = cfg.logout;
      layout = [
        {
          label = "lock";
          action = "${lockKeyring}; swaylock";
          text = "Lock";
          keybind = "l";
        }
        {
          label = "hibernate";
          action = "${lockKeyring}; systemctl hibernate";
          text = "Hibernate";
          keybind = "h";
        }
        {
          label = "logout";
          action = if config.home.desktop.hypr.enable then "uwsm stop" else "loginctl terminate-user $USER";
          text = "Logout";
          keybind = "e";
        }
        {
          label = "shutdown";
          action = "systemctl poweroff";
          text = "Shutdown";
          keybind = "s";
        }
        {
          label = "suspend";
          action = "${lockKeyring}; systemctl suspend";
          text = "Suspend";
          keybind = "u";
        }
        {
          label = "reboot";
          action = "systemctl reboot";
          text = "Reboot";
          keybind = "r";
        }
      ];
    };
  };
}
