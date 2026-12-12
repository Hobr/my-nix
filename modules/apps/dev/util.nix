{
  flake.modules.homeManager.dev-util =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        # 工具
        tokei
        gf
        python3Packages.huggingface-hub
        python3Packages.hf-xet

        # 二进制
        imhex
        binsider

        # 抓包/逆向
        scrcpy
        proxypin

        rclone
      ];
    };
}
