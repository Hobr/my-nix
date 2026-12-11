{ config, inputs, ... }:
let
  inherit (config.meta) user homeDirectory stateVersion;
in
{
  flake.modules.nixos.user = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    nix.settings.trusted-users = [ user ];
    system.stateVersion = stateVersion;

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      sharedModules = [
        inputs.nix-index-database.homeModules.default
      ];

      users.${user} = {
        fonts.fontconfig.enable = true;

        home = {
          username = user;
          inherit homeDirectory stateVersion;
          pointerCursor.enable = true;
        };

        manual = {
          manpages.enable = false;
          html.enable = false;
          json.enable = false;
        };

        programs.home-manager.enable = true;
        programs.nix-index-database.comma.enable = true;
        systemd.user.startServices = "sd-switch";
      };
    };
  };
}
