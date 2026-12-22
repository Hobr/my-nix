{ inputs, lib, ... }:
{
  flake.modules.nixos.nix =
    { pkgs, ... }:
    let
      flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
    in
    {
      nix = {
        package = pkgs.lixPackageSets.stable.lix;
        registry = lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs;
        channel.enable = false;
        optimise = {
          automatic = true;
          dates = [ "*-*-01/3 03:45:00" ];
        };

        settings = {
          connect-timeout = 5;
          fallback = true;
          warn-dirty = false;

          experimental-features = [
            "cgroups"
            "nix-command"
            "flakes"
          ];

          system-features = [
            "big-parallel"
            "kvm"
            "gccarch-x86-64-v2"
            "gccarch-x86-64-v3"
            "gccarch-x86-64-v4"
          ];

          # 镜像
          substituters = [
            "https://mirrors.ustc.edu.cn/nix-channels/store"
            "https://mirror.nju.edu.cn/nix-channels/store"
            "https://cache.nixos.org/"

            "https://cache.numtide.com"
            "https://codex-desktop-linux.cachix.org"
            "https://cache.bingshan.org"
            "https://nix-community.cachix.org"
            "https://cache.nixos-cuda.org"
            "https://nyx-cache.chaotic.cx/"
          ];

          trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
            "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
            "codex-desktop-linux.cachix.org-1:nX/xy6AdK9hQE24A8ALGjkCKj2ObFmcnemiL5Cid4nk="
            "cache.bingshan.org-1:HqcG/vJ7jeSLU48jV4yg8Ot+rUPP2v0vIAAnDEqVSvk="
            "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
            "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
            "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
          ];
        };
      };

      # Auto Nix GC Root Retention
      services.angrr = {
        enable = true;
        period = "3d";
        timer = {
          enable = true;
          dates = "*-*-01/3 02:45:00";
        };
      };

      # 文档
      documentation = {
        man.enable = true;
        doc.enable = false;
        dev.enable = false;
        info.enable = false;
      };
    };
}
