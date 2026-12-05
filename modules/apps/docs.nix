{
  flake.modules.homeManager.docs =
    { pkgs, ... }:
    {
      programs.sioyek = {
        enable = true;
        bindings = { };
        config = { };
      };

      home.packages = with pkgs; [
        # 文献
        zotero
        # 办公
        libreoffice
        # 阅读
        foliate
        # 学习
        anki-bin
        # 笔记
        obsidian
      ];
    };
}
