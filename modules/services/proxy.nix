{ config, ... }:
let
  inherit (config.meta) user;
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

      networking.proxy.default = "http://127.0.0.1:7891";

      programs.proxychains = {
        enable = true;
        package = pkgs.proxychains-ng;
        quietMode = true;

        # 代理
        proxies = {
          sock = {
            enable = true;
            type = "socks5";
            host = "127.0.0.1";
            port = 7891;
          };
          http = {
            enable = true;
            type = "http";
            host = "127.0.0.1";
            port = 7891;
          };
        };
      };

      home-manager.users.${user}.imports = [ config.flake.modules.homeManager.proxy ];
    };

  flake.modules.homeManager.proxy =
    { pkgs, ... }:
    {
      programs.git.settings = {
        http.proxy = "http://127.0.0.1:7891";
        https.proxy = "http://127.0.0.1:7891";
      };

      programs.ssh.settings."github.com" = {
        HostName = "ssh.github.com";
        User = "git";
        Port = 443;
        addKeysToAgent = "yes";
        identityFile = "~/.ssh/id_ed25519";
        identitiesOnly = true;
        ProxyCommand = "${pkgs.netcat}/bin/nc -v -x 127.0.0.1:7891 %h %p";
      };
    };
}
