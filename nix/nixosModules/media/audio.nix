{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.media.audio;
  user = config.sys.user.name;
in
{
  options.sys.media.audio.enable = mkEnableOption "audio";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      # MPD
      services.mpd = {
        enable = true;
        extraConfig = "";
      };

      # MPD歌词
      services.mpd-mpris.enable = true;

      # ncmpcpp
      programs.ncmpcpp = {
        enable = true;
        bindings = [ ];
        settings = { };
      };

      home.packages = with pkgs; [
        # 音乐播放器
        amberol
      ];
    };
  };
}
