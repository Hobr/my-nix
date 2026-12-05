{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.media.video;
  user = config.sys.user.name;
in
{
  options.sys.media.video.enable = mkEnableOption "enable";

  config = {
    home-manager.users.${user} = {
      programs.mpv = {
        inherit (cfg) enable;
        package = pkgs.mpv.override {
          scripts = with pkgs.mpvScripts; [
            uosc
            mpris
            webtorrent-mpv-hook
            thumbfast
            quality-menu
            seekTo
            mpv-playlistmanager
          ];
        };

        defaultProfiles = [ "gpu-hq" ];

        config = {
          hwdec = "auto-safe";
          vo = "gpu";
          gpu-context = "wayland";

          force-window = true;
          ytdl-format = "bestvideo+bestaudio";
        };
      };

      home.packages =
        with pkgs;
        optionals cfg.enable [
          ffmpeg
          yt-dlp
          mkvtoolnix
          losslesscut-bin
          aegisub
        ];
    };
  };
}
