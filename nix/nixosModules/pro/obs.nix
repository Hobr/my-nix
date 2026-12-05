{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.pro.obs;
  user = config.sys.user.name;
in
{
  options.sys.pro.obs.enable = mkEnableOption "obs";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.obs-studio = {
        enable = true;

        plugins = with pkgs.obs-studio-plugins; [
          wlrobs
          obs-vaapi
          obs-gstreamer
          obs-multi-rtmp
          obs-vkcapture
        ];
      };
    };
  };
}
