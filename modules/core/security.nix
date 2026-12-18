{
  flake.modules.nixos.security = {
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
        enableGnomeKeyring = true;
        gnupg.enable = true;
      };
      login = {
        enableGnomeKeyring = true;
        gnupg.enable = true;
      };
      passwd.enableGnomeKeyring = true;
    };

    # Keyring
    services.gnome.gnome-keyring.enable = true;
    services.gnome.gcr-ssh-agent.enable = true;
    services.gnome.glib-networking.enable = true;
    programs.seahorse.enable = true;
    xdg.portal.config.common."org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
  };
}
