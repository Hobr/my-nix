{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.pro.electron;
  user = config.sys.user.name;
in
{
  options.sys.pro.electron.enable = mkEnableOption "electron";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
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
