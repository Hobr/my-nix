{ inputs, ... }:
{
  flake.modules.homeManager.im =
    { pkgs, ... }:
    let
      mkNixPak = inputs.nixpak.lib.nixpak {
        inherit (pkgs) lib;
        inherit pkgs;
      };

      guiBase =
        { sloth, ... }:
        {
          etc.sslCertificates.enable = true;
          locale.enable = true;
          timeZone.enable = true;
          gpu.enable = true;

          dbus = {
            enable = true;
            policies = {
              "org.freedesktop.DBus" = "talk";
              "org.freedesktop.portal.*" = "talk";
              "org.freedesktop.Notifications" = "talk";
              "org.kde.StatusNotifierWatcher" = "talk";
              "org.freedesktop.StatusNotifierWatcher" = "talk";
              "org.fcitx.Fcitx5" = "talk";
              "org.freedesktop.portal.Fcitx" = "talk";
              "org.freedesktop.portal.IBus" = "talk";
              "org.a11y.Bus" = "talk";
            };
          };

          bubblewrap = {
            network = true;
            sockets = {
              wayland = true;
              pipewire = true;
              pulse = true;
            };
            bind.dev = [
              "/dev/nvidia0"
              "/dev/nvidiactl"
              "/dev/nvidia-modeset"
              "/dev/nvidia-uvm"
              "/dev/nvidia-uvm-tools"
              "/dev/video0"
            ];
            bind.ro = [
              "/etc/fonts"
              "/etc/machine-id"
              "/run/current-system/sw/share/icons"
              "/run/current-system/sw/share/themes"
              (sloth.concat' sloth.xdgConfigHome "/user-dirs.dirs")
              (sloth.concat' sloth.xdgConfigHome "/fontconfig")
              (sloth.concat' sloth.xdgConfigHome "/gtk-3.0")
              (sloth.concat' sloth.xdgConfigHome "/gtk-4.0")
              (sloth.concat' sloth.xdgDataHome "/icons")
              (sloth.concat' sloth.xdgDataHome "/fonts")
            ];
          };
        };

      mkChatSandbox =
        {
          package,
          appId,
          desktopFile,
          x11 ? false,
          extraRw,
        }:
        (mkNixPak {
          config =
            { sloth, ... }:
            {
              imports = [ guiBase ];

              app.package = package;
              flatpak = {
                inherit appId desktopFile;
              };

              bubblewrap = {
                sockets.x11 = x11;
                bind.rw = [
                  [
                    (sloth.mkdir (sloth.concat' sloth.appDir "/home"))
                    sloth.homeDir
                  ]
                  (sloth.mkdir (sloth.concat' sloth.homeDir "/Download"))
                ]
                ++ extraRw sloth;
              };
            };
        }).config.env;

      wechatSandboxed = mkChatSandbox {
        package = pkgs.wechat;
        appId = "com.tencent.WeChat";
        desktopFile = "wechat.desktop";
        x11 = true;
        extraRw = sloth: [
          (sloth.mkdir (sloth.concat' sloth.homeDir "/.xwechat"))
          (sloth.mkdir (sloth.concat' sloth.homeDir "/Document/xwechat_files"))
        ];
      };

      qqSandboxed = mkChatSandbox {
        package = pkgs.qq;
        appId = "com.tencent.QQ";
        desktopFile = "qq.desktop";
        x11 = false;
        extraRw = sloth: [
          (sloth.mkdir (sloth.concat' sloth.xdgConfigHome "/QQ"))
        ];
      };
    in
    {
      home.packages = [
        pkgs.telegram-desktop
        qqSandboxed
        wechatSandboxed
        pkgs.vesktop
      ];
    };
}
