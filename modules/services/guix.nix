{ config, ... }:
let
  inherit (config.meta) user;
  inherit (config.meta.proxy) host port;
  inherit (config.flake.modules) homeManager;
  proxyUrl = "http://${host}:${toString port}";
in
{
  flake.modules.nixos.guix =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      nonguixKey = pkgs.writeText "nonguix.pub" ''
        (public-key
         (ecc
          (curve Ed25519)
          (q #C1FD53E5D4CE971933EC50C9F307AE2171A2D3B52C804642A7A35F84F3A4EA98#)))
      '';
      guixPkg = config.services.guix.package;
    in
    {
      services.guix = {
        enable = true;

        substituters = {
          urls = [
            "https://mirror.sjtu.edu.cn/guix-bordeaux"
            "https://mirror.sjtu.edu.cn/guix"
            "https://cache-cdn.guix.moe"
            "https://bordeaux.guix.gnu.org"
            "https://ci.guix.gnu.org"
          ];

          authorizedKeys = [
            "${guixPkg}/share/guix/ci.guix.gnu.org.pub"
            "${guixPkg}/share/guix/bordeaux.guix.gnu.org.pub"
            "${guixPkg}/share/guix/berlin.guix.gnu.org.pub"
            nonguixKey
          ];
        };
      };

      systemd.services.guix-daemon.environment = lib.mkIf (config.networking.proxy.default != null) {
        http_proxy = proxyUrl;
        https_proxy = proxyUrl;
        HTTP_PROXY = proxyUrl;
        HTTPS_PROXY = proxyUrl;
      };

      environment.persistence."/persist".directories = [
        "/gnu"
        "/var/guix"
      ];

      home-manager.users.${user}.imports = [ homeManager.guix ];
    };

  flake.modules.homeManager.guix = {
    xdg.configFile."guix/channels.scm".text = ''
      (list (channel
             (inherit %default-guix-channel)
             (url "https://mirror.sjtu.edu.cn/git/guix.git"))
            (channel
             (name 'nonguix)
             (url "https://gitlab.com/nonguix/nonguix")
             (introduction
              (make-channel-introduction
               "897c1a470da759236cc11798f4e0a5f7d4d59fbc"
               (openpgp-fingerprint
                "2A39 3FFF 68F4 EF7A 3D29  12AF 6F51 20A0 22FB B2D5")))))
    '';
  };
}
