{ config, ... }:
let
  inherit (config.meta) user;
  inherit (config.flake.modules) homeManager;
in
{
  flake.modules.nixos.hyprland =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      sessionCommand = "${lib.getExe config.programs.uwsm.package} start -e -D Hyprland hyprland.desktop";
    in
    {
      # Greet
      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings = {
          initial_session = {
            command = sessionCommand;
            inherit user;
          };
          default_session = {
            command = "${config.services.greetd.package}/bin/agreety --cmd ${lib.escapeShellArg sessionCommand}";
            user = "greeter";
          };
        };
      };

      # Hyprland
      programs.hyprland = {
        enable = true;
        withUWSM = true;
        xwayland.enable = true;
      };

      # XDG
      xdg.portal.enable = true;
      environment.systemPackages = [ pkgs.xdg-utils ];

      home-manager.users.${user}.imports = [ homeManager.hyprland ];
    };

  flake.modules.homeManager.hyprland =
    { config, lib, ... }:
    let
      luaInline = lib.generators.mkLuaInline;
    in
    {
      imports = [
        ./_animations.nix
        ./_rules.nix
        ./_binds.nix
      ];

      options.desktop.hyprland.monitors = lib.mkOption {
        type =
          with lib.types;
          listOf (submodule {
            options = {
              output = lib.mkOption {
                type = str;
                description = "Monitor output name.";
              };
              mode = lib.mkOption {
                type = str;
                default = "preferred";
                description = "Monitor mode.";
              };
              position = lib.mkOption {
                type = str;
                default = "auto";
                description = "Monitor position.";
              };
              scale = lib.mkOption {
                type = oneOf [
                  int
                  float
                  str
                ];
                default = "auto";
                description = "Monitor scale.";
              };
            };
          });
        default = [ ];
        description = "Hyprland monitor definitions.";
      };

      config = {
        xdg.configFile."uwsm/env-hyprland".text = ''
          # Cursor
          export HYPRCURSOR_THEME=rose-pine-hyprcursor
          export HYPRCURSOR_SIZE=28

          # QT
          export QT_QPA_PLATFORM='wayland;xcb'
          export QT_WAYLAND_DISABLE_WINDOWDECORATION=1
          export QT_AUTO_SCREEN_SCALE_FACTOR=1

          # Wayland
          export NIXOS_OZONE_WL=1
          export GDK_BACKEND=wayland,x11
          export XDG_SESSION_TYPE=wayland
          export SDL_VIDEODRIVER=wayland
          export MOZ_ENABLE_WAYLAND=1
        '';

        wayland.windowManager.hyprland = {
          enable = true;
          systemd.enable = false;
          configType = "lua";

          settings = {
            monitor = config.desktop.hyprland.monitors ++ [
              {
                output = "";
                mode = "preferred";
                position = "auto";
                scale = "auto";
              }
            ];

            on = {
              _args = [
                "hyprland.start"
                (luaInline ''
                  function()
                    hl.exec_cmd("Telegram -startintray")
                    hl.exec_cmd("cliphist wipe")
                  end
                '')
              ];
            };

            config = {
              general = {
                # 窗口边框大小
                border_size = 2;
                # 窗口间间隙
                gaps_in = 5;
                # 窗口与屏幕边框间隔
                gaps_out = 15;
                # 布局
                layout = "dwindle";
                # 单击调整窗口大小
                resize_on_border = true;
              };

              # 二叉树布局
              dwindle = {
                # 保持分割
                preserve_split = true;
                # 精确分割
                smart_split = false;
              };

              decoration = {
                # 圆角半径
                rounding = 15;
                rounding_power = 2;
                # 活动窗口不透明度
                active_opacity = 1;
                # 不活动窗口不透明度
                inactive_opacity = 1;
                # 全屏窗口不透明度
                fullscreen_opacity = 1.0;

                # 模糊
                blur = {
                  # 启用
                  enabled = true;
                  # 大小
                  size = 6;
                  # 模糊程度
                  passes = 2;
                  # 优化
                  new_optimizations = true;
                  # 模糊菜单
                  popups = true;
                };

                # 阴影
                shadow = {
                  # 启用
                  enabled = true;
                  # 范围
                  range = 2;
                  # 清晰
                  sharp = true;
                };
              };

              input = {
                follow_mouse = 1;
                sensitivity = 0;

                touchpad = {
                  disable_while_typing = true;
                  natural_scroll = false;
                  scroll_factor = 1.0;
                  tap_to_click = true;
                };
              };

              # 触控
              gestures.workspace_swipe_touch = true;

              # 杂项
              misc = {
                # 禁用随机背景
                disable_hyprland_logo = true;
                # 禁用启动画面渲染
                disable_splash_rendering = true;
                # 聚焦于请求聚焦的端口
                focus_on_activate = true;
              };

              # OpenGL
              opengl = {
                # 减少NVIDIA闪烁
                nvidia_anti_flicker = true;
              };

              # 生态
              ecosystem = {
                # 禁用更新新闻
                no_update_news = true;
                # 禁用捐赠提示
                no_donation_nag = true;
              };

              animations.enabled = true;
            };

            gesture = {
              fingers = 3;
              direction = "horizontal";
              action = "workspace";
            };
          };
        };

        # 壁纸
        services.hyprpaper.enable = true;

        # Polkit
        services.hyprpolkitagent.enable = true;

        # 截图
        programs.hyprshot.enable = true;

        # 截图标注
        programs.satty = {
          enable = true;
          settings.general = {
            early-exit = true;
            copy-command = "wl-copy";
            output-filename = "${config.xdg.userDirs.pictures}/screenshot-%Y%m%d-%H%M%S.png";
          };
        };
      };
    };
}
