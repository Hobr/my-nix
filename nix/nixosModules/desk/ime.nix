{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.desk.ime;
  user = config.sys.user.name;
in
{
  options.sys.desk.ime.enable = mkEnableOption "ime";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      i18n.inputMethod = {
        enable = true;
        type = "fcitx5";
        fcitx5 = {
          waylandFrontend = true;

          addons = with pkgs; [
            (fcitx5-rime.override { rimeDataPkgs = [ rime-ice ]; })
            fcitx5-mozc
            fcitx5-gtk
            qt6Packages.fcitx5-chinese-addons
            qt6Packages.fcitx5-configtool
          ];

          settings.addons.classicui.globalSection = {
            Theme = mkForce "plasma";
            UseDarkTheme = false;
          };
        };
      };

      # 触屏键盘
      home.packages = [ pkgs.wvkbd ];
    };
  };
}
