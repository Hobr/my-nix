{ inputs, self, ... }:
{
  flake.modules.nixos.zerotier =
    { config, lib, ... }:
    let
      hostSopsFile = self + "/secrets/${config.networking.hostName}.yaml";
    in
    {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      services.zerotierone = {
        enable = true;
        joinNetworks = [
          "ec98eddfd4694f42"
        ];
      };

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/zerotier-one";
          mode = "0700";
        }
      ];

      sops.secrets.zerotier_identity_secret =
        lib.mkIf (config.sops.age.keyFile != null && builtins.pathExists hostSopsFile)
          {
            sopsFile = hostSopsFile;
            path = "/persist/var/lib/zerotier-one/identity.secret";
            mode = "0600";
            restartUnits = [ "zerotierone.service" ];
          };
    };
}
