{ lib, ... }:
{
  flake.modules.nixos.nh = {
    programs.nh = {
      enable = true;
      flake = lib.mkDefault "/data/Project/my-nix";
      clean = {
        enable = true;
        dates = "*-*-01/3 03:00:00";
        extraArgs = "--keep-since 3d --keep 5";
      };
    };
  };
}
