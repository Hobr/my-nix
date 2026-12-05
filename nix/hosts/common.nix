{
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    inputs.chaotic.nixosModules.default
    inputs.home-manager.nixosModules.home-manager
    inputs.impermanence.nixosModules.impermanence
    inputs.lanzaboote.nixosModules.lanzaboote
    inputs.stylix.nixosModules.stylix

    ../nixosModules/_default.nix
  ];

  sys = {
    config = {
      nix.enable = true;
      kernel.enable = true;
      locale.enable = true;
    };

    disk = {
      persist.enable = true;
      device.enable = true;
    };

    boot = {
      bootvine.enable = true;
      systemd-boot.enable = true;
      tpm.enable = true;
      secure-boot.enable = true;
    };

    io = {
      driver.enable = true;
      network.enable = true;
      audio.enable = true;
      bluetooth.enable = true;
    };

    desk = {
      hyprland.enable = true;
      waybar.enable = true;
      menu.enable = true;
      ime.enable = true;

      tool = {
        clipboard = true;
        notice = true;
        xdg = true;
        pointer = true;
        theme = true;
      };
    };

    program = {
      shell.enable = true;
      secure.enable = true;
      nh.enable = true;
      proxy.enable = true;
      ld.enable = true;
      ssh.enable = true;
      mosh.enable = true;
      zerotier.enable = true;
    };

    web = {
      browser.enable = true;
      im.enable = true;
      mail.enable = false;
      music.enable = true;
      download.enable = true;
      sync.enable = false;
    };

    software = {
      docs.enable = true;
      terminal.enable = true;
    };

    media = {
      audio.enable = false;
      video.enable = true;
      image.enable = true;
    };

    dev = {
      agent.enable = true;
      git.enable = true;
      gpg.enable = true;
      nix.enable = true;
      direnv.enable = true;
      util.enable = true;

      editor = {
        vscode = true;
      };
    };

    util = {
      gnu.enable = true;
      zellij.enable = true;
      file.enable = true;
      cli.enable = true;
    };

    pro = {
      video.enable = false;
      audio.enable = false;
      image.enable = false;
      obs.enable = true;
      electron.enable = false;
    };
  };

  # 主题
  stylix = {
    enable = true;
    enableReleaseChecks = false;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/sakura.yaml";

    # 指针
    cursor = {
      name = "rose-pine-hyprcursor";
      package = pkgs.rose-pine-hyprcursor;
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
  };
  stylix.targets.kmscon.enable = false;

  # 系统版本
  system.stateVersion = "27.05";
}
