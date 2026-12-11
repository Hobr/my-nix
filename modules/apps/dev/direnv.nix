{
  flake.modules.homeManager.direnv =
    { pkgs, ... }:
    {
      programs.direnv = {
        enable = true;
        nix-direnv = {
          enable = true;
          package = pkgs.lixPackageSets.stable.nix-direnv;
        };
        config.global.hide_env_diff = true;
      };
    };
}
