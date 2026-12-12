{
  flake.modules.nixos.media-video = {
    # NVENC 录屏
    programs.gpu-screen-recorder = {
      enable = true;
      gtk.enable = true;
    };
  };

  flake.modules.homeManager = {
    media-audio =
      { pkgs, ... }:
      {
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

    media-image =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          # 选色
          hyprpicker
          # 图片查看器
          loupe
          # 图片库
          libwebp
          imagemagick
        ];
      };

    media-video =
      { pkgs, ... }:
      {
        programs.mpv = {
          enable = true;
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
            vo = "gpu-next";
            gpu-context = "wayland";

            force-window = true;
            ytdl-format = "bestvideo+bestaudio";
          };
        };

        home.packages = with pkgs; [
          ffmpeg
          yt-dlp
          mkvtoolnix
          losslesscut-bin
          aegisub
        ];
      };
  };
}
