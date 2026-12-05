{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.dev.util;
  user = config.sys.user.name;
in
{
  options.sys.dev.util.enable = mkEnableOption "util";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      home.packages = with pkgs; [
        # 工具
        tokei
        cloc
        gdbgui
        python3Packages.huggingface-hub
        python3Packages.hf-xet

        # 二进制
        ghex

        # 抓包/逆向
        apktool
        jadx
        frida-tools
        reqable
        proxypin
      ];
    };
  };
}
