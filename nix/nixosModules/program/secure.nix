{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.program.secure;
in
{
  options.sys.program.secure.enable = mkEnableOption "enable";

  config = mkIf cfg.enable {
    # Rtkit
    security.rtkit.enable = true;

    # Polkit
    security.polkit.enable = true;

    # Sudo
    security.sudo = {
      enable = true;
      wheelNeedsPassword = false;
    };

    # PAM
    security.pam.services = {
      greetd = {
        oo7.enable = true;
        gnupg.enable = true;
      };
      login = {
        oo7.enable = true;
        gnupg.enable = true;
      };
      passwd.oo7.enable = true;
    };

    # Keyring
    services.oo7.enable = true;
    services.gnome.gcr-ssh-agent.enable = true;
    services.gnome.glib-networking.enable = true;
    services.dbus.packages = [ pkgs.gcr_3 ];
    programs.seahorse.enable = true;
    xdg.portal.config.common."org.freedesktop.impl.portal.Secret" = [ "oo7-portal" ];

    # Logind
    services.logind = {
      enable = true;
      settings.Login = {
        HandleLidSwitch = "suspend";
        HandleLidSwitchExternalPower = "lock";
        HandlePowerKey = "suspend";
      };
    };
  };
}
