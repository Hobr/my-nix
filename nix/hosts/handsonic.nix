{
  imports = [
    ./common.nix

    ../hardware/handsonic/kernel.nix
    ../hardware/handsonic/filesystem.nix
    ../hardware/handsonic/hardware.nix
  ];

  # 主机名
  networking.hostName = "handsonic";

  # 用户
  users.users = {
    kanade = {
      isNormalUser = true;
      uid = 1000;
      hashedPassword = "$y$j9T$C0UuVeSpwcZT/Ig7k/IIK0$W0jxMqKUPiExoWaQ0TWiO8ZL9I5eg2t5MH8N/EBz2B0";
      extraGroups = [
        "wheel"
        "networkmanager"
        "tss"
        "dialout"
        "video"
        "docker"
        "kvm"
        "qemu-libvirtd"
        "libvirtd"
      ];
    };
  };

  nix.settings.trusted-users = [ "kanade" ];
  services.greetd.settings.initial_session.user = "kanade";

  sys = {
    user.name = "kanade";

    gpu.nvidia.enable = true;

    desk.hyprland.monitor = [
      {
        output = "eDP-1";
        mode = "2560x1440@165";
        position = "auto";
        scale = 1;
      }
      {
        output = "HDMI-A-1";
        mode = "2560x1440@144";
        position = "auto";
        scale = 1;
      }
    ];

    program = {
      virtual.enable = true;
      docker.enable = true;
    };
  };

  # 壁纸
  stylix.image = ../assets/wallpaper.jpg;
}
