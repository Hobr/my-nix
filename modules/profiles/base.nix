{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (config.meta) user;
  inherit (config.flake.modules) nixos homeManager;
in
{
  flake.modules.nixos.base = {
    imports = [
      inputs.impermanence.nixosModules.impermanence

      nixos.nixpkgs
      nixos.nix
      nixos.kernel
      nixos.locale
      nixos.user
      nixos.security
      nixos.power
      nixos.driver
      nixos.network
      nixos.disk-tools
      nixos.shell
      nixos.ssh
      nixos.mosh
      nixos.nh
      nixos.ld
      nixos.zerotier
    ];

    environment.persistence."/persist".enable = lib.mkDefault false;

    home-manager.users.${user}.imports = [ homeManager.base ];
  };

  flake.modules.homeManager.base = {
    imports = [
      homeManager.cli
      homeManager.file
      homeManager.gnu
      homeManager.zellij
    ];
  };
}
