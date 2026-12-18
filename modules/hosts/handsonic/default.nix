{
  config,
  inputs,
  self,
  ...
}:
let
  inherit (config.meta) user uid;
  inherit (config.flake.modules) nixos;
in
{
  flake.diskoConfigurations.handsonic = ./_disko.nix;

  flake.nixosConfigurations.handsonic = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      nixos.base
      nixos.desktop
      nixos.dev

      nixos.disko
      nixos.bootvine
      nixos.boot-secure
      nixos.tpm
      nixos.persist
      nixos.sops
      nixos.nvidia
      nixos.gaming
      nixos.docker
      nixos.virt
      nixos.proxy

      ./_disko.nix
      ./_hardware.nix
      ./_kernel.nix

      (
        { config, ... }:
        {
          networking.hostName = "handsonic";

          systemd.tmpfiles.rules = [ "d /data 0755 ${user} users -" ];
          services.btrbk.instances.btrbk.settings.volume."/btrfs".subvolume."@data" = { };

          sops.secrets.user_password = {
            sopsFile = self + "/secrets/handsonic.yaml";
            neededForUsers = true;
          };

          users.users.${user} = {
            isNormalUser = true;
            inherit uid;
            hashedPasswordFile = config.sops.secrets.user_password.path;
            extraGroups = [
              "wheel"
              "networkmanager"
              "dialout"
              "video"
            ];
          };

          stylix.image = self + "/assets/wallpaper.jpg";

          home-manager.users.${user} = {
            desktop.mango.monitors = [
              "name:^HDMI-A-1$,width:2560,height:1440,refresh:144,x:0,y:0,scale:1"
              "name:^eDP-1$,width:2560,height:1440,refresh:165,x:2560,y:0,scale:1"
            ];

            # 动态显示器布局管理
            services.shikane = {
              enable = true;
              settings = {
                profile = [
                  {
                    name = "dual-hdmi-left";
                    output = [
                      {
                        match = "HDMI-A-1";
                        enable = true;
                        mode = "2560x1440@144Hz";
                        position = {
                          x = 0;
                          y = 0;
                        };
                        scale = 1.0;
                      }
                      {
                        match = "eDP-1";
                        enable = true;
                        mode = "2560x1440@165Hz";
                        position = {
                          x = 2560;
                          y = 0;
                        };
                        scale = 1.0;
                      }
                    ];
                  }
                  {
                    name = "laptop-only";
                    output = [
                      {
                        match = "eDP-1";
                        enable = true;
                        mode = "2560x1440@165Hz";
                        position = {
                          x = 0;
                          y = 0;
                        };
                        scale = 1.0;
                      }
                    ];
                  }
                ];
              };
            };
          };
        }
      )
    ];
  };
}
