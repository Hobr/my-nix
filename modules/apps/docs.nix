{
  flake.modules.homeManager.docs =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        # Office
        libreoffice-stable
        # 文献
        zotero
        # 阅读
        foliate
        # 学习
        anki-bin
      ];
    };
}
