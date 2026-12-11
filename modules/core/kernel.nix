{
  flake.modules.nixos.kernel =
    { pkgs, ... }:
    {
      # 内核
      boot = {
        # 版本
        kernelPackages = pkgs.linuxPackages_cachyos-bore;

        # /tmp 独立 tmpfs
        tmp.useTmpfs = true;

        # 内核参数
        kernelParams = [ "systemd.gpt_auto=0" ];
        kernelModules = [ "tcp_bbr" ];

        kernel.sysctl = {
          # BBR
          "net.core.default_qdisc" = "fq";
          "net.ipv4.tcp_congestion_control" = "bbr";

          # zram
          "vm.swappiness" = 180;
          "vm.page-cluster" = 0;
          "vm.watermark_boost_factor" = 0;
          "vm.watermark_scale_factor" = 125;

          # 提升文件监控上限 (VS Code / Syncthing / CodeGraph)
          "fs.inotify.max_user_watches" = 524288;
          "fs.inotify.max_user_instances" = 1024;
        };
      };

      # scx
      services.scx-loader = {
        enable = true;
        config.default_sched = "scx_lavd";
      };

      # 内存压缩交换
      zramSwap = {
        enable = true;
        algorithm = "zstd";
        memoryPercent = 50;
        priority = 100;
      };

      # OOM 保护
      systemd.oomd = {
        enable = true;
        enableRootSlice = true;
        enableSystemSlice = true;
        enableUserSlices = true;
      };

      # 限制持久化日志与崩溃转储体积
      services.journald.settings.Journal = {
        SystemMaxUse = "200M";
        MaxRetentionSec = "14day";
      };

      systemd.coredump.settings.Coredump = {
        MaxUse = "100M";
      };
    };
}
