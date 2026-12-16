{
  flake.modules.homeManager = {
    cli =
      { pkgs, ... }:
      {
        # Bat(cat)
        programs.bat = {
          enable = true;
          config = {
            style = "numbers,changes,header";
            italic-text = "always";
          };
          extraPackages = with pkgs.bat-extras; [
            prettybat
            batwatch
            batpipe
            batman
            batdiff
          ];
        };

        home.sessionVariables = {
          MANPAGER = "sh -c 'col -bx | bat -l man -p'";
          MANROFFOPT = "-c";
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
          defaultCommand = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git";
          defaultOptions = [
            "--height 50%"
            "--layout=reverse"
            "--border=rounded"
            "--info=inline"
          ];
          fileWidget = {
            command = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git";
            options = [
              "--preview 'bat --color=always --style=numbers --line-range=:300 {}'"
              "--preview-window=right:55%:wrap"
            ];
          };
          changeDirWidget = {
            command = "fd --type d --strip-cwd-prefix --hidden --follow --exclude .git";
            options = [
              "--preview 'eza --tree --level=2 --color=always --icons {}'"
              "--preview-window=right:50%"
            ];
          };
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
          extraPackages = with pkgs; [
            fd
            bat
            ripgrep
            eza
          ];
          settings = {
            ui = {
              ui_scale = 90;
              orientation = "landscape";
              preview_panel = {
                size = 55;
                scrollbar = true;
              };
            };
          };
          channels = {
            systemd-user = {
              metadata = {
                name = "systemd-user";
                description = "User systemd units";
                requirements = [ "systemctl" ];
              };
              source.command = "systemctl --user list-unit-files --no-legend --no-pager | awk '{print $1}'";
              preview.command = "SYSTEMD_COLORS=1 systemctl --user status '{}'";
            };
            jj-log = {
              metadata = {
                name = "jj-log";
                description = "Jujutsu revision log";
                requirements = [ "jj" ];
              };
              source = {
                command = ''jj log --no-graph --color=never -T 'change_id.shortest(8) ++ " " ++ description.first_line() ++ "\n"' '';
                output = "{split: :0}";
              };
              preview.command = "jj show --color=always '{0}'";
            };
          };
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

    file =
      { pkgs, ... }:
      {
        # 终端
        programs.yazi = {
          enable = true;
          enableFishIntegration = true;
          shellWrapperName = "y";
          extraPackages = with pkgs; [ ouch ];

          plugins = {
            git = {
              package = pkgs.yaziPlugins.git;
              setup = true;
            };
            full-border = {
              package = pkgs.yaziPlugins.full-border;
              setup = true;
            };
            smart-enter = pkgs.yaziPlugins.smart-enter;
            ouch = pkgs.yaziPlugins.ouch;
            chmod = pkgs.yaziPlugins.chmod;
            mount = pkgs.yaziPlugins.mount;
          };

          keymap.mgr.prepend_keymap = [
            {
              on = [ "l" ];
              run = "plugin smart-enter";
              desc = "Enter directory or open file";
            }
            {
              on = [ "C" ];
              run = "plugin ouch";
              desc = "Compress with ouch";
            }
            {
              on = [
                "c"
                "m"
              ];
              run = "plugin chmod";
              desc = "Chmod on selected files";
            }
            {
              on = [ "M" ];
              run = "plugin mount";
              desc = "Open mount manager";
            }
          ];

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
            plugin = {
              prepend_fetchers = [
                {
                  url = "*";
                  run = "git";
                  group = "git";
                }
                {
                  url = "*/";
                  run = "git";
                  group = "git";
                }
              ];
              prepend_previewers = [
                {
                  mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
                  run = "ouch";
                }
              ];
            };
          };
        };
      };

    gnu =
      { pkgs, ... }:
      {
        programs.grep.enable = true;
        programs.jq.enable = true;

        home.packages = with pkgs; [
          coreutils-full
          gnumake
          gnused
          gnutar
        ];
      };
  };
}
