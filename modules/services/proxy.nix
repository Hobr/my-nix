{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (config.meta) user;
  inherit (config.meta.proxy) host port;
  homeManagerProxy = config.flake.modules.homeManager.proxy;
  url = "http://${host}:${toString port}";
  addr = "${host}:${toString port}";

  providers = [
    "Pokemon"
    "Dogegg"
    "Mojie"
    "Luckyg"
  ];

  regions = [
    {
      name = "香港";
      filter = "(?i)港|hk|hongkong|hong kong|🇭🇰";
    }
    {
      name = "日本";
      filter = "(?i)日|jp|japan|tokyo|osaka|🇯🇵";
    }
    {
      name = "新加坡";
      filter = "(?i)坡|狮城|sg|singapore|🇸🇬";
    }
  ];

  providerSecretName = name: "mihomo_sub_${lib.toLower name}";

  indentLines =
    prefix: str:
    lib.concatMapStringsSep "\n" (line: if line == "" then "" else prefix + line) (
      lib.splitString "\n" (lib.removeSuffix "\n" str)
    );
in
{
  flake.modules.nixos.proxy =
    { config, pkgs, ... }:
    let
      providersYaml = lib.concatMapStringsSep "\n\n" (
        name:
        indentLines "  " ''
          ${name}:
            type: http
            url: "${config.sops.placeholder.${providerSecretName name}}"
            path: ./providers/${lib.toLower name}.yaml
            interval: 3600
            health-check:
              enable: true
              url: https://www.gstatic.com/generate_204
              interval: 300
            override:
              additional-prefix: "[${name}] "
            exclude-filter: "(?i)剩余|流量|到期|过期|重置|官网|地址|群|套餐"
        ''
      ) providers;

      providerGroupsYaml = lib.concatMapStringsSep "\n\n" (
        name:
        indentLines "  " ''
          - name: ${name}
            type: select
            use:
              - ${name}
        ''
      ) providers;

      providerItemsYaml = lib.concatMapStringsSep "\n" (name: "      - ${name}") providers;

      regionItemsYaml = lib.concatMapStringsSep "\n" (region: "      - ${region.name}") regions;
      regionUseYaml = lib.concatMapStringsSep "\n" (name: "    - ${name}") providers;

      regionGroupsYaml = lib.concatMapStringsSep "\n\n" (
        region:
        indentLines "  " (
          ''
            - name: ${region.name}
              type: url-test
              url: https://www.gstatic.com/generate_204
              interval: 300
              tolerance: 50
              filter: "${region.filter}"
              use:
          ''
          + regionUseYaml
        )
      ) regions;
    in
    {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      sops = {
        secrets = lib.genAttrs (map providerSecretName providers) (_: { });

        templates."mihomo.yaml" = {
          restartUnits = [ "mihomo.service" ];
          content = ''
            # 基础设置
            mixed-port: ${toString port} # 代理端口
            allow-lan: true # 局域网设备
            bind-address: "*"
            mode: rule # 规则分流模式
            log-level: warning
            ipv6: true
            find-process-mode: strict # 严格进程匹配
            unified-delay: true # 统一延迟测速
            tcp-concurrent: true # TCP 并发连接提速
            external-controller: ${host}:9090 # WebUI 控制面板

            # GeoData
            geodata-mode: true
            geo-auto-update: false

            # 状态持久化
            profile:
              store-selected: true
              store-fake-ip: true

            # 域名嗅探
            sniffer:
              enable: true
              parse-pure-ip: true
              override-destination: true
              sniff:
                HTTP:
                  ports: [80, 8080-8880]
                  override-destination: true
                TLS:
                  ports: [443, 8443]
                QUIC:
                  ports: [443, 8443]
              skip-domain:
                - "Mijia Cloud"
                - "+.push.apple.com"

            # TUN
            tun:
              enable: true
              device: Meta
              stack: mixed
              auto-route: true
              auto-detect-interface: true
              strict-route: false
              dns-hijack:
                - any:53
                - tcp://any:53
              route-exclude-address:
                - 10.0.0.0/8
                - 172.16.0.0/12
                - 192.168.0.0/16
                - 100.64.0.0/10
                - 224.0.0.0/4
                - 255.255.255.255/32

            # DNS
            dns:
              enable: true
              ipv6: true
              respect-rules: true # DNS 查询遵循分流
              use-system-hosts: true
              enhanced-mode: fake-ip
              fake-ip-range: 198.18.0.1/16
              fake-ip-range6: fdfe:dcba:9876::1/64
              # 不使用 Fake-IP 的域名
              fake-ip-filter:
                - "*.lan"
                - "*.local"
                - "*.arpa"
                - "localhost.ptlogin2.qq.com"
                - "+.msftconnecttest.com"
                - "+.msftncsi.com"
                - "time.*.com"
                - "ntp.*.com"
              # 引导 DNS
              default-nameserver:
                - 223.5.5.5
                - 119.29.29.29
                - 2400:3200::1
              # 代理节点域名解析 DNS
              proxy-server-nameserver:
                - https://223.5.5.5/dns-query
                - https://1.12.12.12/dns-query
              # 直连域名 DNS
              direct-nameserver:
                - https://223.5.5.5/dns-query
                - https://1.12.12.12/dns-query
              # 海外DNS
              nameserver:
                - https://dns.cloudflare.com/dns-query
                - https://dns.google/dns-query
              # 国内与私有域名使用国内 DoH
              nameserver-policy:
                "geosite:cn,private":
                  - https://223.5.5.5/dns-query
                  - https://1.12.12.12/dns-query
                "+.steamcontent.com":
                  - https://223.5.5.5/dns-query
                  - https://1.12.12.12/dns-query
                "+.steamserver.net":
                  - https://223.5.5.5/dns-query
                  - https://1.12.12.12/dns-query

            # 订阅源
            proxy-providers:
            ${providersYaml}

            # 策略组
            proxy-groups:
              # 默认出国总入口
              - name: Proxy
                type: select
                proxies:
                  - Auto
                  - Fallback
            ${regionItemsYaml}
            ${providerItemsYaml}
                  - DIRECT

              # 全局自动测速优选
              - name: Auto
                type: url-test
                url: https://www.gstatic.com/generate_204
                interval: 300
                tolerance: 50
                use:
            ${providerItemsYaml}

              # 全局故障转移
              - name: Fallback
                type: fallback
                url: https://www.gstatic.com/generate_204
                interval: 300
                use:
            ${providerItemsYaml}

              # AI 服务专用
              - name: AI
                type: select
                proxies:
                  - Proxy
                  - Auto
            ${regionItemsYaml}
            ${providerItemsYaml}
                use:
            ${providerItemsYaml}

              # 广告拦截
              - name: AdBlock
                type: select
                proxies:
                  - REJECT
                  - DIRECT

              # 国内游戏与系统 CDN 优化
              - name: Direct
                type: select
                proxies:
                  - DIRECT
                  - Proxy

              # 按地区自动测速组
            ${regionGroupsYaml}

              # 按机场手动选节点组
            ${providerGroupsYaml}

            # 分流规则
            rules:
              # DNS/DoH 路由防死循环
              - DOMAIN,doh.pub,DIRECT
              - DOMAIN,dns.alidns.com,DIRECT
              - IP-CIDR,223.5.5.5/32,DIRECT,no-resolve
              - IP-CIDR,119.29.29.29/32,DIRECT,no-resolve
              - IP-CIDR,1.12.12.12/32,DIRECT,no-resolve
              - DOMAIN,dns.cloudflare.com,Proxy
              - DOMAIN,dns.google,Proxy
              - IP-CIDR,1.1.1.1/32,Proxy,no-resolve
              - IP-CIDR,8.8.8.8/32,Proxy,no-resolve
              # P2P 与文件同步进程强制直连
              - PROCESS-NAME,zerotier-one,DIRECT
              - PROCESS-NAME,syncthing,DIRECT
              - PROCESS-NAME,qbittorrent,DIRECT
              - PROCESS-NAME,aria2c,DIRECT
              # 局域网与私有地址直连
              - GEOSITE,private,DIRECT
              - GEOIP,private,DIRECT,no-resolve
              # 广告拦截与 AI 专属分流
              - GEOSITE,category-ads-all,AdBlock
              - GEOSITE,category-ai-!cn,AI
              # 国内游戏平台与系统 CDN 直连优化
              - DOMAIN-SUFFIX,steamcontent.com,Direct
              - DOMAIN-SUFFIX,steamserver.net,Direct
              - GEOSITE,steam@cn,Direct
              - GEOSITE,category-games-cn,Direct
              - GEOSITE,category-games@cn,Direct
              - GEOSITE,apple@cn,Direct
              - GEOSITE,microsoft@cn,Direct
              # 国内流量直连, 其余走默认代理出口
              - GEOSITE,cn,DIRECT
              - GEOIP,cn,DIRECT,no-resolve
              - MATCH,Proxy
          '';
        };
      };

      services.mihomo = {
        enable = true;
        tunMode = true;
        processesInfo = true;
        webui = pkgs.metacubexd;
        configFile = config.sops.templates."mihomo.yaml".path;
      };

      systemd.services.mihomo.preStart = ''
        ln -sfn ${pkgs.v2ray-geoip}/share/v2ray/geoip.dat /var/lib/private/mihomo/geoip.dat
        ln -sfn ${pkgs.v2ray-domain-list-community}/share/v2ray/geosite.dat /var/lib/private/mihomo/geosite.dat
      '';

      networking = {
        firewall = {
          trustedInterfaces = [ "Meta" ];
          extraReversePathFilterRules = ''
            iifname "Meta" accept
          '';
        };

        proxy = {
          default = url;
          noProxy = "127.0.0.1,localhost,::1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16,.local";
        };
      };

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/private/mihomo";
          mode = "0700";
        }
      ];

      home-manager.users.${user}.imports = [ homeManagerProxy ];
    };

  flake.modules.homeManager.proxy =
    { pkgs, ... }:
    {
      programs.git.settings = {
        http.proxy = url;
        https.proxy = url;
      };

      programs.ssh.settings."github.com" = {
        HostName = "ssh.github.com";
        User = "git";
        Port = 443;
        addKeysToAgent = "yes";
        identityFile = "~/.ssh/id_ed25519";
        identitiesOnly = true;
        ProxyCommand = "${pkgs.netcat}/bin/nc -v -x ${addr} %h %p";
      };
    };
}
