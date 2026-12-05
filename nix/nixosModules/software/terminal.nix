{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.sys.software.terminal;
  user = config.sys.user.name;
in
{
  options.sys.software.terminal.enable = mkEnableOption "terminal";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.ghostty = {
        enable = true;
        enableFishIntegration = true;
        settings = {
          # 隐藏标题栏
          window-decoration = false;

          # 关闭时不弹窗确认
          confirm-close-surface = false;

          # 窗口内边距
          window-padding-x = 8;
          window-padding-y = 8;

          # 均分边缘多余像素
          window-padding-balance = true;

          # 单实例快速启动
          gtk-single-instance = true;

          # 不记忆窗口大小
          window-save-state = "never";

          # 输入时隐藏鼠标
          mouse-hide-while-typing = true;

          # 选中自动复制
          copy-on-select = "clipboard";

          # 粘贴多行命令保护
          clipboard-paste-protection = true;

          # 支持点击打开链接
          link-url = true;
        };
      };
    };
  };
}
