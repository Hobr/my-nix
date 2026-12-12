{ lib, ... }:
{
  flake.modules.nixos.network = {
    # DNS服务
    services.resolved = {
      enable = true;
      settings = {
        Resolve = {
          # DNSSEC
          DNSSEC = "allow-downgrade";

          # 后备DNS
          FallbackDNS = [
            "8.8.8.8"
            "1.1.1.1"
          ];
        };
      };
    };

    networking = {
      useDHCP = lib.mkDefault true;

      # 防火墙
      nftables.enable = true;
      firewall = {
        enable = true;
        checkReversePath = "loose";
      };

      # NetworkManager
      networkmanager = {
        enable = true;
        # DNS服务
        dns = "systemd-resolved";

        # 无线网络
        wifi = {
          # 使用设备MAC
          macAddress = "permanent";
          # 查找WIFI时随机MAC
          scanRandMacAddress = true;
        };
      };
    };

    # NetworkManager-wait-online
    systemd.services.NetworkManager-wait-online.enable = false;

    # 网络诊断 (带特权能力封装)
    programs.bandwhich.enable = true;
    programs.trippy.enable = true;

    environment.persistence."/persist".directories = [
      {
        directory = "/etc/NetworkManager/system-connections";
        mode = "0700";
      }
      "/var/lib/NetworkManager"
    ];
  };
}
