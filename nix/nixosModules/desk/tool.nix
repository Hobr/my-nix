{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.desk.tool;
  user = config.sys.user.name;
  hmCfg = config.home-manager.users.${user};
in
{
  options.sys.desk.tool = {
    clipboard = mkEnableOption "clipboard";
    notice = mkEnableOption "notice";
    xdg = mkEnableOption "xdg";
    pointer = mkEnableOption "pointer";
    theme = mkEnableOption "theme";
  };

  config = {
    home-manager.users.${user} = {
      # 粘贴板
      services.cliphist = {
        enable = cfg.clipboard;
        systemdTargets = [ hmCfg.wayland.systemd.target ];
      };
      home.packages = optionals cfg.clipboard [ pkgs.wl-clipboard ];

      # 消息通知
      services.swaync.enable = cfg.notice;

      # XDG
      xdg = {
        enable = cfg.xdg;

        userDirs = {
          enable = cfg.xdg;

          # 目录
          createDirectories = cfg.xdg;
          desktop = "${config.sys.user.homeDirectory}/Desktop";
          download = "${config.sys.user.homeDirectory}/Download";
          documents = "${config.sys.user.homeDirectory}/Document";
          pictures = "${config.sys.user.homeDirectory}/Picture";
          videos = "${config.sys.user.homeDirectory}/Video";
          music = "${config.sys.user.homeDirectory}/Music";
          templates = "${config.sys.user.homeDirectory}/Template";
        };
      };
    };
  };
}
