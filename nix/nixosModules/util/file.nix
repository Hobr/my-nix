{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.util.file;
  user = config.sys.user.name;
in
{
  options.sys.util.file.enable = mkEnableOption "file";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      # 终端
      programs.yazi = {
        enable = true;
        enableFishIntegration = true;
      };

      # 图形
      home.packages = with pkgs; [
        nautilus
      ];
    };
  };
}
