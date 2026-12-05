{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.util.gnu;
  user = config.sys.user.name;
in
{
  options.sys.util.gnu.enable = mkEnableOption "gnu";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      home.packages = with pkgs; [
        coreutils-full
        gnumake
        gnused
        gnugrep
        gnutar
        jq
      ];
    };
  };
}
