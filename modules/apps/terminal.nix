{
  flake.modules.homeManager.terminal = {
    programs.kitty = {
      enable = true;
      settings = {
        # 不记忆窗口大小
        remember_window_size = false;
        # 关闭时不弹窗确认
        confirm_os_window_close = 0;
        # 窗口内边距
        window_padding_width = 8;
        # 关闭提示音
        enable_audio_bell = false;

        # 选中自动复制
        copy_on_select = "clipboard";
        # 复制时智能去除行尾空格
        strip_trailing_spaces = "smart";
        # 静止/输入后自动隐藏鼠标
        mouse_hide_wait = 3;
        # 粘贴 URL 自动加引号，大段内容弹窗确认
        paste_actions = "quote-urls-at-prompt,confirm-if-large";

        # 光标拖尾动画
        cursor_trail = 1;
        # 竖线光标
        cursor_shape = "beam";
        # 关闭光标闪烁
        cursor_blink_interval = 0;
        # 同步显示器刷新率
        sync_to_monitor = true;

        # 历史回滚行数
        scrollback_lines = 10000;
        # pager 搜索缓冲大小 (MB)
        scrollback_pager_history_size = 10;
      };
    };
  };
}
