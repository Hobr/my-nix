{ config, ... }:
let
  inherit (config.meta) user;
  inherit (config.flake.modules) homeManager;
in
{
  flake.modules.nixos.dev = {
    home-manager.users.${user}.imports = [ homeManager.dev ];
  };

  flake.modules.homeManager.dev = {
    imports = [
      homeManager.agent
      homeManager.git
      homeManager.gpg
      homeManager.dev-nix
      homeManager.direnv
      homeManager.dev-util
      homeManager.vscode
      homeManager.emacs
    ];
  };
}
