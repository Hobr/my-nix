{ config, ... }:
let
  inherit (config.meta) user;
  inherit (config.flake.modules) nixos homeManager;
in
{
  flake.modules.nixos.desktop = {
    imports = [
      nixos.audio
      nixos.bluetooth
      nixos.stylix
      # nixos.hyprland
      nixos.mango
      nixos.noctalia
      nixos.media-video
      nixos.sync
    ];

    home-manager.users.${user}.imports = [ homeManager.desktop ];
  };

  flake.modules.homeManager.desktop = {
    imports = [
      homeManager.noctalia
      homeManager.ime
      homeManager.desktop-tools
      homeManager.terminal
      homeManager.docs
      homeManager.browser
      homeManager.im
      homeManager.download
      homeManager.media-video
      homeManager.media-image
    ];
  };
}
