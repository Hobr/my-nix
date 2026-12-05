{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.dev.nix;
  user = config.sys.user.name;
in
{
  options.sys.dev.nix.enable = mkEnableOption "nix";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      home.packages = with pkgs; [
        nixfmt
        nixpkgs-review
        nixpkgs-vet
        nix-init
        nix-update
        nix-prefetch-github
      ];
    };
  };
}
