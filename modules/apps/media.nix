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
      { config, ... }:
      {
        # MPD
        services.mpd = {
          enable = true;
          musicDirectory = config.xdg.userDirs.music;
          extraConfig = ''
            audio_output {
              type "pipewire"
              name "PipeWire Sound Server"
            }
            auto_update "yes"
          '';
        };

        # MPD歌词
        services.mpd-mpris.enable = true;

        # rmpc
        programs.rmpc = {
          enable = true;
          config = ''
            #![enable(implicit_some)]
            #![enable(unwrap_newtypes)]
            #![enable(unwrap_variant_newtypes)]
            (
                address: "127.0.0.1:6600",
                volume_step: 5,
                max_fps: 60,
                scrolloff: 3,
                wrap_navigation: true,
                enable_mouse: true,
                enable_config_hot_reload: true,
                status_update_interval_ms: 500,
                select_current_song_on_change: true,
                album_art: (
                    method: Kitty,
                    max_size_px: (width: 1200, height: 1200),
                    vertical_align: Center,
                    horizontal_align: Center,
                ),
            )
          '';
        };

        # 音乐播放器
        services.amberol = {
          enable = true;
          enableRecoloring = true;
          replaygain = "track";
        };
      };

    media-image =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          # 选色
          hyprpicker
          # 图片查看器
          loupe
          gthumb
          # 图片库
          libwebp
          imagemagick
        ];
      };

    media-video =
      { config, pkgs, ... }:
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

        # 视频下载
        programs.yt-dlp = {
          enable = true;
          settings = {
            format = "bv*+ba/b";
            merge-output-format = "mkv";
            embed-metadata = true;
            embed-thumbnail = true;
            embed-subs = true;
            sub-langs = "zh.*,en.*,ja.*";
            sponsorblock-mark = "all";
            downloader = "aria2c";
            downloader-args = "aria2c:'-c -x8 -s8 -k1M'";
            paths = "home:${config.xdg.userDirs.videos}";
            output = "%(title)s [%(id)s].%(ext)s";
          };
        };

        home.packages = with pkgs; [
          ffmpeg
          mkvtoolnix
          losslesscut-bin
          aegisub
        ];
      };
  };
}
