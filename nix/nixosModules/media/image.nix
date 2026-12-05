{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.media.image;
  user = config.sys.user.name;
in
{
  options.sys.media.image.enable = mkEnableOption "image";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      home.packages = with pkgs; [
        # 选色
        hyprpicker
        # 图片库
        libwebp
        imagemagick
      ];
    };
  };
}
