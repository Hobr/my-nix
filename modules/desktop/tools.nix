{
  flake.modules.homeManager.desktop-tools =
    { config, pkgs, ... }:
    let
      homeDir = config.home.homeDirectory;
    in
    {
      # 粘贴板
      home.packages = [ pkgs.wl-clipboard ];

      # 截图标注
      programs.satty = {
        enable = true;
        settings.general = {
          early-exit = true;
          copy-command = "wl-copy";
          output-filename = "${config.xdg.userDirs.pictures}/screenshot-%Y%m%d-%H%M%S.png";
        };
      };

      # XDG
      xdg = {
        enable = true;

        configFile."mimeapps.list".force = true;

        mimeApps = {
          enable = true;

          defaultApplications = {
            "text/html" = "google-chrome.desktop";
            "application/xhtml+xml" = "google-chrome.desktop";
            "application/x-extension-htm" = "google-chrome.desktop";
            "application/x-extension-html" = "google-chrome.desktop";
            "application/x-extension-shtml" = "google-chrome.desktop";
            "application/x-extension-xhtml" = "google-chrome.desktop";
            "application/x-extension-xht" = "google-chrome.desktop";
            "x-scheme-handler/http" = "google-chrome.desktop";
            "x-scheme-handler/https" = "google-chrome.desktop";
            "x-scheme-handler/about" = "google-chrome.desktop";
            "x-scheme-handler/unknown" = "google-chrome.desktop";

            "application/pdf" = "emacsclient.desktop";
            "inode/directory" = "dev.noctalia.luciole.desktop";

            "image/png" = "org.gnome.Loupe.desktop";
            "image/jpeg" = "org.gnome.Loupe.desktop";
            "image/gif" = "org.gnome.Loupe.desktop";
            "image/webp" = "org.gnome.Loupe.desktop";
            "image/bmp" = "org.gnome.Loupe.desktop";
            "image/tiff" = "org.gnome.Loupe.desktop";
            "image/avif" = "org.gnome.Loupe.desktop";
            "image/jxl" = "org.gnome.Loupe.desktop";
            "image/svg+xml" = "org.gnome.Loupe.desktop";
            "image/heif" = "org.gnome.Loupe.desktop";
            "image/heic" = "org.gnome.Loupe.desktop";

            "video/mp4" = "mpv.desktop";
            "video/x-matroska" = "mpv.desktop";
            "video/webm" = "mpv.desktop";
            "video/quicktime" = "mpv.desktop";
            "video/x-msvideo" = "mpv.desktop";
            "video/mpeg" = "mpv.desktop";
            "video/ogg" = "mpv.desktop";

            "x-scheme-handler/mailto" = "thunderbird.desktop";
            "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
            "x-scheme-handler/ton" = "org.telegram.desktop.desktop";
            "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
            "x-scheme-handler/jetbrains" = "jetbrainsd.desktop";
            "x-scheme-handler/antigravity" = "antigravity.desktop";
            "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
            "x-scheme-handler/codex" = "chatgpt.desktop";
          };
        };

        userDirs = {
          enable = true;

          # 目录
          createDirectories = true;
          desktop = "${homeDir}/Desktop";
          download = "${homeDir}/Download";
          documents = "${homeDir}/Document";
          pictures = "${homeDir}/Picture";
          videos = "${homeDir}/Video";
          music = "${homeDir}/Music";
          templates = "${homeDir}/Template";
        };
      };
    };
}
