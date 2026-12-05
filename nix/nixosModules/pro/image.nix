{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.pro.image;
  user = config.sys.user.name;
in
{
  options.sys.pro.image.enable = mkEnableOption "image";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      home.packages = with pkgs; [
        # 图片处理
        gimp3
        inkscape
        upscayl-ncnn
      ];
    };
  };
}
