{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.sys.desk.menu;
  user = config.sys.user.name;
in
{
  options.sys.desk.menu.enable = mkEnableOption "menu";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.fuzzel = {
        enable = true;
      };
    };
  };
}
