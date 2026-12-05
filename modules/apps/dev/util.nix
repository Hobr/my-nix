{
  flake.modules.homeManager.dev-util =
    { pkgs, ... }:
    {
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

        ventoy-full-gtk
        rclone
      ];
    };
}
