{
  config,
  inputs,
  ...
}:
let
  inherit (config.meta) user;
  inherit (config.flake.modules) homeManager;
in
{
  flake.modules.nixos.mango =
    { config, lib, ... }:
    {
      imports = [ inputs.mango.nixosModules.mango ];

      programs.mango.enable = true;

      # Greet
      services.greetd = {
        enable = true;
        settings = {
          initial_session = {
            command = lib.getExe config.programs.mango.package;
            inherit user;
          };
          default_session.user = "greeter";
        };
      };

      xdg.portal.config.mango = {
        "org.freedesktop.impl.portal.Secret" = lib.mkForce [ "gnome-keyring" ];
        "org.freedesktop.impl.portal.FileChooser" = lib.mkForce [ "luciole" ];
        "org.freedesktop.impl.portal.Inhibit" = lib.mkForce [ "gtk" ];
      };

      home-manager.users.${user}.imports = [ homeManager.mango ];
    };

  flake.modules.homeManager.mango =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      colors = config.lib.stylix.colors;
      sessionEnv = {
        XCURSOR_THEME = config.stylix.cursor.name;
        XCURSOR_SIZE = toString config.stylix.cursor.size;
        QT_QPA_PLATFORM = "wayland;xcb";
        QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
        QT_AUTO_SCREEN_SCALE_FACTOR = "1";
        NIXOS_OZONE_WL = "1";
        GDK_BACKEND = "wayland,x11";
        XDG_SESSION_TYPE = "wayland";
        SDL_VIDEODRIVER = "wayland";
        MOZ_ENABLE_WAYLAND = "1";
        __GLX_VENDOR_LIBRARY_NAME = "nvidia";
        LIBVA_DRIVER_NAME = "nvidia";
        NVD_BACKEND = "direct";
        ELECTRON_OZONE_PLATFORM_HINT = "auto";
        GSK_RENDERER = "gl";
      };
    in
    {
      imports = [ inputs.mango.hmModules.mango ];

      options.desktop.mango.monitors = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [ ];
        description = "Mango monitor_rule entries.";
      };

      config = {
        systemd.user.sessionVariables = sessionEnv;

        home.packages = with pkgs; [
          grim
          slurp
        ];

        wayland.windowManager.mango = {
          enable = true;

          systemd = {
            enable = true;
            variables = [ "--all" ];
          };

          autostart_sh = ''
            Telegram -startintray &
          '';

          settings = {
            # 环境变量
            env = lib.mapAttrsToList (k: v: "${k},${v}") sessionEnv;

            # 视效与动画
            blur = 1;
            blur_layer = 0;
            blur_optimized = 1;
            blur_params = {
              radius = 5;
              num_passes = 2;
            };
            shadows = 1;
            shadow_only_floating = 1;
            border_radius = 12;
            border_px = 2;
            focused_opacity = 1.0;
            unfocused_opacity = 1.0;
            gap_inner_horizontal = 5;
            gap_inner_vertical = 5;
            gap_outer_horizontal = 12;
            gap_outer_vertical = 12;

            animations = 1;
            layer_animations = 1;
            animation_type_open = "slide";
            animation_type_close = "slide";

            # 交互与触控板
            cursor_size = config.stylix.cursor.size;
            focus_on_activate = 1;
            sloppy_focus = 1;
            warp_cursor = 1;
            drag_tile_to_tile = 1;
            tap_to_click = 1;
            trackpad_natural_scrolling = 0;
            trackpad_disable_while_typing = 1;

            # Scroller 布局
            scroller_default_proportion = 0.6;
            scroller_default_proportion_single = 1.0;
            scroller_proportion_preset = "0.5,0.66,0.8,1.0";

            # Stylix 配色
            root_color = "0x${colors.base00}ff";
            border_color = "0x${colors.base03}ff";
            focus_color = "0x${colors.base0D}ff";
            maximized_screen_color = "0x${colors.base0B}ff";
            urgent_color = "0x${colors.base08}ff";
            scratchpad_color = "0x${colors.base0E}ff";
            global_color = "0x${colors.base0C}ff";
            overlay_color = "0x${colors.base0A}ff";

            # 显示器
            monitor_rule = config.desktop.mango.monitors;

            # 工作区默认使用 scroller
            tag_rule = map (i: "id:${toString i},layout_name:scroller") (lib.range 1 9);

            # 窗口规则
            window_rule = [
              "is_floating:1,app_id:^Emulator$"
              "is_floating:1,width:1080,height:720,app_id:^dev\\.noctalia\\.luciole-chooser$"
              "is_floating:1,app_id:^com\\.gabm\\.satty$"
              "is_floating:1,stay_focused:1,app_id:^soteria$"
              "is_floating:1,is_global:1,title:^(Picture-in-Picture|画中画)$"
            ];

            # 快捷键
            bind = [
              # 软件
              "SUPER,q,spawn,kitty"
              "SUPER,a,spawn,google-chrome"
              "SUPER,e,spawn,code"
              "SUPER,w,spawn,noctalia msg panel-toggle launcher"
              "SUPER,v,spawn,noctalia msg panel-toggle clipboard"
              "SUPER,l,spawn,noctalia msg session lock"

              # 截图
              "SUPER,Print,spawn_shell,g=$(slurp -d) && [ -n \"$g\" ] && grim -g \"$g\" - | satty -f -"
              "SUPER+SHIFT,Print,spawn_shell,grim - | satty -f -"
              "NONE,Print,spawn_shell,grim \"$HOME/Picture/screenshot-$(date +%Y%m%d-%H%M%S).png\""

              # 窗口与布局
              "SUPER,x,killclient,"
              "SUPER,f,togglefloating,"
              "SUPER,m,togglemaximizescreen,"
              "SUPER+SHIFT,f,togglefullscreen,"
              "SUPER,Tab,toggleworkspaceoverview,all"
              "SUPER,n,switch_layout"
              "SUPER,r,reload_config"
              "SUPER,s,toggle_scratchpad"
              "ALT,x,switch_proportion_preset,"
              "ALT,e,set_proportion,1.0"

              # 焦点与移动
              "SUPER,Left,focusdir,left"
              "SUPER,Right,focusdir,right"
              "SUPER,Up,focusdir,up"
              "SUPER,Down,focusdir,down"
              "SUPER+SHIFT,Left,move_client,left"
              "SUPER+SHIFT,Right,move_client,right"
              "SUPER+SHIFT,Up,move_client,up"
              "SUPER+SHIFT,Down,move_client,down"
            ]
            ++ (map (i: "SUPER,${toString i},view,${toString i},0") (lib.range 1 9))
            ++ (map (i: "SUPER+SHIFT,${toString i},tag,${toString i},0") (lib.range 1 9));

            # 锁屏可用媒体与亮度键
            bindl = [
              "NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
              "NONE,XF86AudioLowerVolume,spawn,wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%-"
              "NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
              "NONE,XF86AudioMicMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
              "NONE,XF86MonBrightnessDown,spawn,brightnessctl -e4 -n2 set 5%-"
              "NONE,XF86MonBrightnessUp,spawn,brightnessctl -e4 -n2 set 5%+"
              "NONE,XF86AudioPlay,spawn,playerctl play-pause"
              "NONE,XF86AudioNext,spawn,playerctl next"
              "NONE,XF86AudioPrev,spawn,playerctl previous"
              "NONE,XF86AudioStop,spawn,playerctl stop"
            ];

            # 鼠标与滚轮
            mousebind = [
              "SUPER,btn_left,moveresize,curmove"
              "SUPER,btn_right,moveresize,curresize"
            ];

            axisbind = [
              "SUPER,UP,viewtoleft_have_client"
              "SUPER,DOWN,viewtoright_have_client"
            ];

            # 触控板手势
            gesturebind = [
              "none,left,3,focusdir,left"
              "none,right,3,focusdir,right"
              "none,up,3,enterworkspaceoverview"
              "none,down,3,leaveworkspaceoverview"
              "none,left,4,viewtoright,0"
              "none,right,4,viewtoleft,0"
            ];
          };
        };
      };
    };
}
