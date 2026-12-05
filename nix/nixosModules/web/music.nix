{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.web.music;
  user = config.sys.user.name;
in
{
  options.sys.web.music.enable = mkEnableOption "music";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      home.packages = with pkgs; [
        pear-desktop
      ];
    };
  };
}
