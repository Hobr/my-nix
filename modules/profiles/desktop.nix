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
      nixos.hyprland
    ];

    home-manager.users.${user}.imports = [ homeManager.desktop ];
  };

  flake.modules.homeManager.desktop = {
    imports = [
      homeManager.waybar
      homeManager.fuzzel
      homeManager.ime
      homeManager.desktop-tools
      homeManager.terminal
      homeManager.docs
      homeManager.browser
      homeManager.im
      homeManager.download
      homeManager.music
      homeManager.media-video
      homeManager.media-image
    ];
  };
}
