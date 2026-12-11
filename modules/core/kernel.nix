{
  flake.modules.nixos.kernel =
    { pkgs, ... }:
    {
      # 内核
      boot = {
        # 版本
        kernelPackages = pkgs.linuxPackages_cachyos-bore;

        # 内核参数
        kernelParams = [ "systemd.gpt_auto=0" ];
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
    };
}
