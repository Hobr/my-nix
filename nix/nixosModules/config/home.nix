{
  config,
  lib,
  inputs,
  ...
}:
with lib;
let
  user = config.sys.user.name;
in
{
  options.sys.user = {
    name = mkOption {
      type = types.str;
      default = "kanade";
      description = "Primary user name.";
    };

    homeDirectory = mkOption {
      type = types.str;
      default = "/home/${config.sys.user.name}";
      description = "Primary user home directory.";
    };
  };

  config = {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      extraSpecialArgs = { inherit inputs; };
      sharedModules = [
        inputs.chaotic.homeModules.default
        inputs.nix-index-database.homeModules.default
      ];

      users.${user} = {
        fonts.fontconfig.enable = true;

        home = {
          username = user;
          homeDirectory = config.sys.user.homeDirectory;
          stateVersion = "27.05";
          pointerCursor.enable = true;
        };

        manual = {
          manpages.enable = false;
          html.enable = false;
          json.enable = false;
        };

        programs.home-manager.enable = true;
        systemd.user.startServices = "sd-switch";
      };
    };
  };
}
