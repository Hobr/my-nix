{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.pro.audio;
  user = config.sys.user.name;
in
{
  options.sys.pro.audio.enable = mkEnableOption "audio";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      home.packages = with pkgs; [
        # 音频编辑
        audacity
      ];
    };
  };
}
