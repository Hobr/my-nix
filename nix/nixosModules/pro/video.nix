{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.pro.video;
  user = config.sys.user.name;
in
{
  options.sys.pro.video.enable = mkEnableOption "video";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      home.packages = with pkgs; [
        blender
      ];
    };
  };
}
