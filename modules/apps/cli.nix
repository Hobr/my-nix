{
  flake.modules.homeManager = {
    cli =
      { pkgs, ... }:
      {
        # Bat(cat)
        programs.bat = {
          enable = true;
          extraPackages = with pkgs.bat-extras; [
            prettybat
            batwatch
            batpipe
            batman
            batdiff
          ];
        };

        # Zoxide(cd)
        programs.zoxide.enable = true;

        # Broot(tree)
        programs.broot.enable = true;

        # eza(ls)
        programs.eza = {
          enable = true;
          git = true;
          icons = "auto";
        };

        # 目录颜色
        programs.dircolors.enable = true;

        # Ripgrep(grep)
        programs.ripgrep.enable = true;

        # Btop(top)
        programs.btop = {
          enable = true;
          settings = {
            update_ms = 500;
          };
        };

        # fzf(fd)
        programs.fzf = {
          enable = true;
          historyWidget.command = "";
        };

        # less
        programs.less.enable = true;

        # feh(图片查看器)
        programs.feh = {
          enable = true;

          buttons = {
            prev_img = [
              3
              "C-3"
            ];
            zoom_in = 4;
            zoom_out = "C-4";
          };

          keybindings = {
            prev_img = [
              "h"
              "Left"
            ];
            zoom_in = "plus";
            zoom_out = "minus";
          };
        };

        # Ranger
        programs.ranger.enable = true;

        # Fastfetch
        programs.fastfetch.enable = true;

        programs.info.enable = true;

        # Tealdeer (tldr)
        programs.tealdeer = {
          enable = true;
          settings.updates.auto_update = true;
        };

        # Television (通用模糊查找 TUI)
        programs.television = {
          enable = true;
          enableFishIntegration = true;
        };

        home.packages = with pkgs; [
          screen
          nitch
          bpftools_full
          manix

          brightnessctl
          trash-cli

          sd
          dialog

          p7zip
          zip
          unzip
          rar

          openssl
          inetutils
          xh
          hyperfine
          just
          scooter
        ];
      };

    file =
      { pkgs, ... }:
      {
        # 终端
        programs.yazi = {
          enable = true;
          enableFishIntegration = true;
        };

        # 图形
        home.packages = with pkgs; [
          nautilus
        ];
      };

    gnu =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          coreutils-full
          gnumake
          gnused
          gnugrep
          gnutar
          jq
        ];
      };
  };
}
