{
  flake.modules.homeManager.download =
    { config, pkgs, ... }:
    {
      # Aria
      programs.aria2 = {
        enable = true;
        settings = {
          dir = config.xdg.userDirs.download;
          continue = true;
          max-connection-per-server = 16;
          split = 16;
          min-split-size = "1M";
          file-allocation = "none";
          disk-cache = "64M";
        };
      };

      home.packages = with pkgs; [
        qbittorrent-enhanced
        wget
      ];
    };
}
