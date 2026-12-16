{
  flake.modules.homeManager.docs =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        # 文献
        zotero
      ];

      # Office
      programs.onlyoffice.enable = true;

      # 阅读器
      programs.readest = {
        enable = true;
        settings = {
          telemetryEnabled = false;
        };
      };
    };
}
