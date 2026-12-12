{
  flake.modules.homeManager.desktop-tools =
    { config, pkgs, ... }:
    let
      homeDir = config.home.homeDirectory;
    in
    {
      # 粘贴板
      home.packages = [ pkgs.wl-clipboard ];

      # XDG
      xdg = {
        enable = true;

        userDirs = {
          enable = true;

          # 目录
          createDirectories = true;
          desktop = "${homeDir}/Desktop";
          download = "${homeDir}/Download";
          documents = "${homeDir}/Document";
          pictures = "${homeDir}/Picture";
          videos = "${homeDir}/Video";
          music = "${homeDir}/Music";
          templates = "${homeDir}/Template";
        };
      };
    };
}
