{
  flake.modules.homeManager = {
    obs =
      { pkgs, ... }:
      {
        programs.obs-studio = {
          enable = true;

          plugins = with pkgs.obs-studio-plugins; [
            wlrobs
            obs-vaapi
            obs-gstreamer
            obs-multi-rtmp
            obs-vkcapture
          ];
        };
      };

    pro-audio =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          # 音频编辑
          audacity
        ];
      };

    pro-video =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          blender
        ];
      };

    pro-image =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          # 图片处理
          gimp3
          inkscape
          upscayl-ncnn
        ];
      };

    pro-electron =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          # 电路设计
          librepcb
          klayout
          circt
          # 仿真
          yosys
          qucs-s
          # 模拟器
          qtrvsim
          # Verilog
          verilog
          verilator
          verible
          # 波形
          gtkwave
        ];
      };
  };
}
