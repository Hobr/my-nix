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
          fcitx5-with-addons = pkgs.qt6Packages.fcitx5-with-addons.override {
            withConfigtool = false;
          };

          addons = with pkgs; [
            (fcitx5-rime.override { rimeDataPkgs = [ rime-ice ]; })
            fcitx5-mozc
            fcitx5-gtk
            qt6Packages.fcitx5-chinese-addons
          ];

          settings = {
            inputMethod = {
              GroupOrder."0" = "Default";
              "Groups/0" = {
                Name = "Default";
                "Default Layout" = "us";
                DefaultIM = "pinyin";
              };
              "Groups/0/Items/0".Name = "keyboard-us";
              "Groups/0/Items/1".Name = "pinyin";
              "Groups/0/Items/2".Name = "mozc";
            };

            addons = {
              classicui.globalSection = {
                Theme = lib.mkForce "plasma";
                UseDarkTheme = false;
              };

              pinyin.globalSection = {
                CloudPinyinEnabled = true;
                CloudPinyinIndex = 2;
                CloudPinyinAnimation = true;
              };

              cloudpinyin.globalSection = {
                Backend = "Google";
                MinimumPinyinLength = 2;
              };
            };
          };
        };
      };
    };
}
