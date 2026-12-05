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
      nixos.docker
      nixos.virt
      nixos.proxy

      ./_hardware.nix
      (import ./_filesystem.nix { inherit uid; })
      ./_kernel.nix

      {
        networking.hostName = "handsonic";

        users.users.${user} = {
          isNormalUser = true;
          inherit uid;
          hashedPassword = "$y$j9T$C0UuVeSpwcZT/Ig7k/IIK0$W0jxMqKUPiExoWaQ0TWiO8ZL9I5eg2t5MH8N/EBz2B0";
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

          desktop.hyprland.monitors = [
            {
              output = "eDP-1";
              mode = "2560x1440@165";
              position = "auto";
              scale = 1;
            }
            {
              output = "HDMI-A-1";
              mode = "2560x1440@144";
              position = "auto";
              scale = 1;
            }
          ];
        };
      }
    ];
  };
}
