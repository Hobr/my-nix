{ lib, ... }:
{
  flake.modules.nixos.nh = {
    programs.nh = {
      enable = true;
      flake = lib.mkDefault "/data/Project/my-nix";
      clean.enable = true;
      clean.extraArgs = "--keep-since 3d --keep 10";
    };
  };
}
