{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.ssh = {
    services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };

    users.users.${user}.openssh.authorizedKeys.keys = [
      # OnePlus
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGHIYXY5coDxuGsg+DcYRRI/2/AjU0YOqh4m3yLm1Z61"
    ];

    environment.persistence."/persist".files = [
      "/etc/ssh/ssh_host_ed25519_key"
      "/etc/ssh/ssh_host_ed25519_key.pub"
      "/etc/ssh/ssh_host_rsa_key"
      "/etc/ssh/ssh_host_rsa_key.pub"
      "/etc/ssh/ssh_host_mldsa44_ed25519_key"
      "/etc/ssh/ssh_host_mldsa44_ed25519_key.pub"
    ];

    home-manager.users.${user}.imports = [ config.flake.modules.homeManager.ssh ];
  };

  flake.modules.homeManager.ssh = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;

      settings = {
        "kanade" = {
          HostName = "10.1.127.2";
          User = "kanade";
          Port = 22;
        };

        "*" = {
          AddKeysToAgent = "yes";
          ControlMaster = "auto";
          ControlPath = "~/.ssh/cm-%C";
          ControlPersist = "10m";
          ServerAliveInterval = 60;
          ServerAliveCountMax = 3;
          Compression = "yes";
        };
      };
    };

    home.file.".ssh/id_ed25519.pub".text = ''
      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFA9RZrEZKg4k/0RgQdnfanyOPjMgB8mXjaUHw1B2fSn mail@hobr.site
    '';

    home.sessionVariables = {
      SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/gcr/ssh";
    };
  };
}
