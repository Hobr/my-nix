{ inputs, ... }:
{
  flake.modules.nixos.stylix =
    { pkgs, ... }:
    {
      imports = [ inputs.stylix.nixosModules.stylix ];

      stylix = {
        enable = true;
        enableReleaseChecks = false;
        base16Scheme = "${pkgs.base16-schemes}/share/themes/sakura.yaml";

        # 指针
        cursor = {
          name = "BreezeX-RosePineDawn-Linux";
          package = pkgs.rose-pine-cursor;
          size = 28;
        };

        # 图标
        icons = {
          enable = true;
          dark = "Papirus";
          light = "Papirus";
          package = pkgs.catppuccin-papirus-folders.override {
            accent = "lavender";
            flavor = "latte";
          };
        };

        # 透明
        opacity = {
          applications = 1.0;
          desktop = 0.75;
          popups = 0.75;
          terminal = 0.75;
        };

        # 字体
        fonts = {
          sizes = {
            # 程序
            applications = 12;
            # 桌面
            desktop = 10;
            # 弹出
            popups = 10;
            # 终端
            terminal = 12;
          };

          serif = {
            package = pkgs.lxgwPackages.neo-zhisong;
            name = "LXGW Neo ZhiSong Screen";
          };

          sansSerif = {
            package = pkgs.xiaomiPackages.misans;
            name = "MiSans";
          };

          monospace = {
            package = pkgs.maple-mono.NF-CN-unhinted;
            name = "Maple Mono NF CN";
          };

          emoji = {
            package = pkgs.noto-fonts-color-emoji;
            name = "Noto Color Emoji";
          };
        };

        targets.kmscon.enable = false;
      };
    };
}
