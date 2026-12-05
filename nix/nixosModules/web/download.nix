{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.web.download;
  user = config.sys.user.name;
in
{
  options.sys.web.download.enable = mkEnableOption "download";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      # Aria
      programs.aria2 = {
        enable = true;
      };

      home.packages = with pkgs; [
        qbittorrent-enhanced
        wget
        axel
      ];
    };
  };
}
