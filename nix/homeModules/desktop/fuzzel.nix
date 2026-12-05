{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.home.desktop.menu;
in
{
  options.home.desktop.menu.enable = mkEnableOption "menu";

  config = mkIf cfg.enable {
    programs.fuzzel = {
      enable = true;
    };
  };
}
