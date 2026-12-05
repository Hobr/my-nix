{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.sys.dev.direnv;
  user = config.sys.user.name;
in
{
  options.sys.dev.direnv.enable = mkEnableOption "direnv";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
