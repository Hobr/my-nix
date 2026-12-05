{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.home.util.file;
in
{
  options.home.util.file.enable = mkEnableOption "file";

  config = mkIf cfg.enable {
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
}
