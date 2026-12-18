{
  config,
  inputs,
  self,
  ...
}:
let
  inherit (config.meta) user homeDirectory;
in
{
  flake.modules.nixos.sops =
    { config, lib, ... }:
    {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      sops = {
        defaultSopsFile = self + "/secrets/common.yaml";
        age = {
          keyFile = "/persist/var/lib/sops-nix/key.txt";
          sshKeyPaths = [ ];
        };
        gnupg.sshKeyPaths = [ ];

        secrets = {
          github_token = {
            owner = user;
            group = "users";
            mode = "0440";
          };

          ssh_private_key = {
            owner = user;
            group = "users";
            mode = "0600";
            path = "${homeDirectory}/.ssh/id_ed25519";
          };

          gpg_private_key = {
            owner = user;
            group = "users";
            mode = "0400";
          };
        };

        templates."nix-access-tokens.conf" = {
          content = ''
            access-tokens = github.com=${config.sops.placeholder.github_token}
          '';
          owner = user;
          group = "users";
          mode = "0440";
        };
      };

      system.activationScripts = {
        prepareSshDir = {
          deps = [
            "users"
            "groups"
          ];
          text = ''
            mkdir -p "${homeDirectory}/.ssh"
            chown ${user}:users "${homeDirectory}/.ssh"
            chmod 0700 "${homeDirectory}/.ssh"
          '';
        };

        setupSecrets = lib.mkIf (!config.sops.useSystemdActivation) {
          deps = [ "prepareSshDir" ];
        };
      };

      systemd.tmpfiles.rules = [
        "d ${homeDirectory}/.ssh 0700 ${user} users -"
      ];

      nix.extraOptions = ''
        !include ${config.sops.templates."nix-access-tokens.conf".path}
      '';
    };

  flake.modules.homeManager.sops = {
    imports = [ inputs.sops-nix.homeManagerModules.sops ];
  };
}
