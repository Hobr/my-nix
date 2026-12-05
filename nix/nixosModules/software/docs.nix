{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.software.docs;
  user = config.sys.user.name;
in
{
  options.sys.software.docs.enable = mkEnableOption "docs";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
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
  };
}
