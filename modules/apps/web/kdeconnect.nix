{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.kdeconnect = {
    programs.kdeconnect = {
      enable = true;
      package = null;
    };

    home-manager.users.${user}.imports = [ config.flake.modules.homeManager.kdeconnect ];
  };

  flake.modules.homeManager.kdeconnect = {
    services.kdeconnect = {
      enable = true;
      indicator = true;
    };
  };
}
