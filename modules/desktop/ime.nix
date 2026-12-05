{ lib, ... }:
{
  flake.modules.homeManager.ime =
    { pkgs, ... }:
    {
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
            Theme = lib.mkForce "plasma";
            UseDarkTheme = false;
          };
        };
      };

      # 触屏键盘
      home.packages = [ pkgs.wvkbd ];
    };
}
