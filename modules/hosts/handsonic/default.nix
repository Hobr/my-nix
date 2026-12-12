{
  config,
  inputs,
  self,
  ...
}:
let
  inherit (config.meta) user uid;
  inherit (config.flake.modules) nixos homeManager;
in
{
  flake.nixosConfigurations.handsonic = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      nixos.base
      nixos.desktop
      nixos.dev

      nixos.bootvine
      nixos.boot-secure
      nixos.tpm
      nixos.persist
      nixos.sops
      nixos.nvidia
      nixos.gaming
      nixos.sunshine
      nixos.docker
      nixos.virt
      nixos.proxy
      nixos.ollama

      ./_hardware.nix
      (import ./_filesystem.nix { inherit uid; })
      ./_kernel.nix

      (
        { config, ... }:
        {
          networking.hostName = "handsonic";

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
            imports = [ homeManager.obs ];

            # desktop.hyprland.monitors = [
            #   {
            #     output = "eDP-1";
            #     mode = "2560x1440@165";
            #     position = "auto";
            #     scale = 1;
            #   }
            #   {
            #     output = "HDMI-A-1";
            #     mode = "2560x1440@144";
            #     position = "auto";
            #     scale = 1;
            #   }
            # ];

            desktop.mango.monitors = [
              "name:^eDP-1$,width:2560,height:1440,refresh:165,x:0,y:0,scale:1"
              "name:^HDMI-A-1$,width:2560,height:1440,refresh:144,x:2560,y:0,scale:1"
            ];
          };
        }
      )
    ];
  };
}
