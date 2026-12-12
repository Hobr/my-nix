{
  flake.modules.homeManager.docs =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        # Office
        onlyoffice-desktopeditors
        # 文献
        zotero
        # 阅读
        foliate
        # 学习
        anki-bin
      ];
    };
}
