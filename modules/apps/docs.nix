{
  flake.modules.homeManager.docs =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        # Office
        onlyoffice-desktopeditors
        # 文献
        zotero
      ];

      # 阅读器
      programs.readest = {
        enable = true;
        settings = {
          telemetryEnabled = false;
        };
      };
    };
}
