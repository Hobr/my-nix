{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.sync = {
    networking.firewall = {
      allowedTCPPorts = [ 22000 ];
      allowedUDPPorts = [
        22000
        21027
      ];
    };

    home-manager.users.${user}.imports = [ config.flake.modules.homeManager.sync ];
  };

  flake.modules.homeManager.sync = {
    # Syncthing
    services.syncthing.enable = true;

    systemd.user.services.syncthing.Service.UnsetEnvironment =
      "all_proxy ALL_PROXY http_proxy HTTP_PROXY https_proxy HTTPS_PROXY";
  };
}
