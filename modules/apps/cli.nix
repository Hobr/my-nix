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

        # eza(ls)
        programs.eza = {
          enable = true;
          git = true;
          icons = "auto";
        };

        # 目录颜色
        programs.dircolors.enable = true;

        # Ripgrep(grep)
        programs.ripgrep = {
          enable = true;
          arguments = [
            "--smart-case"
            "--hidden"
            "--glob=!.git/*"
            "--max-columns=150"
            "--max-columns-preview"
          ];
        };

        # Btop(top)
        programs.btop = {
          enable = true;
          settings = {
            update_ms = 500;
            shown_boxes = "cpu mem net proc gpu0";
            proc_tree = true;
            rounded_corners = true;
          };
        };

        # fzf(fd)
        programs.fzf = {
          enable = true;
          historyWidget.command = "";
        };
        programs.fd = {
          enable = true;
          hidden = true;
          ignores = [
            ".git/"
            ".direnv/"
            "node_modules/"
          ];
        };

        # less
        programs.less.enable = true;

        # Fastfetch
        programs.fastfetch = {
          enable = true;
          settings = {
            modules = [
              "title"
              "separator"
              "os"
              "kernel"
              "uptime"
              "wm"
              "shell"
              "terminal"
              "cpu"
              "gpu"
              "memory"
              "disk"
              "break"
              "colors"
            ];
          };
        };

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

        # Nixpkgs 模糊搜索
        programs.nix-search-tv = {
          enable = true;
          enableTelevisionIntegration = true;
        };

        # Micro
        programs.micro = {
          enable = true;
          settings = {
            clipboard = "external";
            autosu = true;
            softwrap = true;
            tabstospaces = true;
            tabsize = 2;
            rmtrailingws = true;
            eofnewline = true;
          };
        };

        home.packages = with pkgs; [
          brightnessctl
          trashy

          sd
          gum
          dust

          ouch
          _7zz

          openssl
          doggo
          xh
          hyperfine
          just
          scooter
          lazyjournal
        ];
      };

    file = {
      # 终端
      programs.yazi = {
        enable = true;
        enableFishIntegration = true;
        shellWrapperName = "y";
        settings = {
          mgr = {
            ratio = [
              1
              3
              4
            ];
            sort_by = "natural";
            sort_dir_first = true;
            linemode = "size";
            show_hidden = false;
            show_symlink = true;
          };
          preview = {
            max_width = 1600;
            max_height = 1200;
          };
          opener = {
            edit = [
              {
                run = ''micro "$@"'';
                block = true;
                for = "unix";
              }
            ];
            play = [
              {
                run = ''mpv "$@"'';
                orphan = true;
                for = "unix";
              }
            ];
            image = [
              {
                run = ''loupe "$@"'';
                orphan = true;
                for = "unix";
              }
            ];
          };
          open.prepend_rules = [
            {
              mime = "image/*";
              use = "image";
            }
            {
              mime = "{audio,video}/*";
              use = "play";
            }
          ];
        };
      };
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
