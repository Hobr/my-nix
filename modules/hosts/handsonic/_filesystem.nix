{ uid }:
let
  btrfsOpts = [
    "ssd"
    "discard=async"
    "noatime"
    "space_cache=v2"
    "compress=zstd:1"
  ];

  mkBtrfs = subvol: {
    device = "/dev/mapper/system-root";
    fsType = "btrfs";
    options = btrfsOpts ++ [ "subvol=${subvol}" ];
  };

  ntfsOpts = [
    "nofail"
    "rw"
    "noatime"
    "discard"
    "uid=${toString uid}"
    "gid=100"
  ];

  mkNtfs = uuid: {
    device = "/dev/disk/by-uuid/${uuid}";
    fsType = "ntfs3";
    options = ntfsOpts;
  };
in
{
  # LUKS
  boot.initrd.luks.devices.luksroot = {
    device = "/dev/disk/by-uuid/9dda2070-f5bb-4518-8d38-fc8d71aa0e36";
    allowDiscards = true;
    bypassWorkqueues = true;
  };

  # 挂载
  fileSystems = {
    # 引导
    "/boot" = {
      device = "/dev/disk/by-uuid/532D-B974";
      fsType = "vfat";
      options = [
        "umask=0077"
        "noatime"
        "nosuid"
        "nodev"
        "noexec"
        "x-systemd.automount"
        "x-systemd.idle-timeout=60"
      ];
    };

    # 根目录
    "/" = {
      device = "none";
      fsType = "tmpfs";
      options = [
        "size=8G"
        "mode=755"
      ];
    };

    # 持久化
    "/persist" = (mkBtrfs "@persist") // {
      neededForBoot = true;
    };

    # Nix
    "/nix" = mkBtrfs "@nix";

    # 用户
    "/home" = mkBtrfs "@home";

    # btrbk
    "/btrfs" = {
      device = "/dev/mapper/system-root";
      fsType = "btrfs";
      options = btrfsOpts ++ [ "subvolid=5" ];
    };

    # Windows 分区
    "/mnt/windows" = mkNtfs "48EE4C37EE4C2014";
    "/mnt/data" = mkNtfs "5A9C7E8B6EE23C3F";
  };

  # 交换
  swapDevices = [ { device = "/dev/mapper/system-swap"; } ];

  # nh 默认 flake 路径
  programs.nh.flake = "/mnt/data/Project/my-nix";
}
