{ config, ... }:
let
  inherit (config.meta) user;
  inherit (config.meta.proxy) host port;
  url = "http://${host}:${toString port}";
  addr = "${host}:${toString port}";
in
{
  flake.modules.nixos.proxy =
    { pkgs, ... }:
    {
      programs.clash-verge = {
        enable = true;
        autoStart = true;
        serviceMode = true;
        tunMode = true;
      };

      environment.systemPackages = with pkgs; [
        mihomo
      ];

      networking.proxy.default = url;

      programs.proxychains = {
        enable = true;
        package = pkgs.proxychains-ng;
        quietMode = true;

        # 代理
        proxies = {
          sock = {
            enable = true;
            type = "socks5";
            inherit host port;
          };
          http = {
            enable = true;
            type = "http";
            inherit host port;
          };
        };
      };

      environment.persistence."/persist".directories = [
        "/var/lib/clash-verge-service"
      ];

      home-manager.users.${user}.imports = [ config.flake.modules.homeManager.proxy ];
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
