{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.web.im;
  user = config.sys.user.name;
in
{
  options.sys.web.im.enable = mkEnableOption "im";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {

      home.packages = with pkgs; [
        telegram-desktop
        qq
        wechat
        discord
      ];
    };
  };
}
