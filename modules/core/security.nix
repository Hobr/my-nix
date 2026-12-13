{
  flake.modules.nixos.security =
    { pkgs, ... }:
    {
      # Rtkit
      security.rtkit.enable = true;

      # Polkit
      security.polkit.enable = true;
      security.soteria.enable = true;
      systemd.user.services.polkit-soteria.partOf = [ "graphical-session.target" ];

      # Sudo
      security.sudo.enable = false;
      security.sudo-rs = {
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
    };
}
