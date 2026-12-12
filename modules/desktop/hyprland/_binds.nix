{ lib, ... }:
let
  toLua = lib.generators.toLua { };
  luaInline = lib.generators.mkLuaInline;

  mkBind = keys: dispatcher: bindOptions: {
    _args = [
      keys
      (luaInline dispatcher)
    ]
    ++ lib.optional (bindOptions != null) bindOptions;
  };

  mkExecBindWith =
    keys: command: bindOptions:
    mkBind keys "hl.dsp.exec_cmd(${toLua command})" bindOptions;
  mkExecBind = keys: command: mkExecBindWith keys command null;
  mkModKey = key: luaInline ''mainMod .. " + ${key}"'';

  workspaceBinds = lib.concatMap (
    workspace:
    let
      key = if workspace == 10 then "0" else toString workspace;
      number = toString workspace;
    in
    [
      (mkBind (mkModKey key) ''hl.dsp.focus({ workspace = "${number}" })'' null)
      (mkBind (mkModKey "SHIFT + ${key}") ''hl.dsp.window.move({ workspace = "${number}" })'' null)
    ]
  ) (lib.range 1 10);
in
{
  wayland.windowManager.hyprland.settings = {
    mainMod = {
      _var = "SUPER";
    };

    bind = [
      # 软件
      (mkExecBind (mkModKey "Q") "kitty")
      (mkExecBind (mkModKey "A") "google-chrome")
      (mkExecBind (mkModKey "E") "code")
      (mkExecBind (mkModKey "W") "noctalia msg panel-toggle launcher")
      (mkExecBind (mkModKey "V") "noctalia msg panel-toggle clipboard")
      (mkExecBind (mkModKey "L") "noctalia msg session lock")

      # 截图
      (mkExecBind (mkModKey "PRINT") "hyprshot -m region --raw | satty -f -")
      (mkExecBind (mkModKey "SHIFT + PRINT") "hyprshot -m output --raw | satty -f -")
      (mkExecBind "PRINT" "hyprshot -m output")

      # 窗口
      (mkBind (mkModKey "X") "hl.dsp.window.close()" null)
      (mkBind (mkModKey "F") ''hl.dsp.window.float({ action = "toggle" })'' null)

      (mkBind (mkModKey "left") ''hl.dsp.focus({ direction = "left" })'' null)
      (mkBind (mkModKey "right") ''hl.dsp.focus({ direction = "right" })'' null)
      (mkBind (mkModKey "up") ''hl.dsp.focus({ direction = "up" })'' null)
      (mkBind (mkModKey "down") ''hl.dsp.focus({ direction = "down" })'' null)

      # 特殊工作区
      (mkBind (mkModKey "S") ''hl.dsp.workspace.toggle_special("magic")'' null)
      (mkBind (mkModKey "SHIFT + S") ''hl.dsp.window.move({ workspace = "special:magic" })'' null)
    ]
    ++ workspaceBinds
    ++ [
      (mkBind (mkModKey "mouse_down") ''hl.dsp.focus({ workspace = "e+1" })'' null)
      (mkBind (mkModKey "mouse_up") ''hl.dsp.focus({ workspace = "e-1" })'' null)

      # Pipewire
      (mkExecBindWith "XF86AudioRaiseVolume" "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 3%+" {
        locked = true;
        repeating = true;
      })
      (mkExecBindWith "XF86AudioLowerVolume" "wpctl set-volume @DEFAULT_AUDIO_SINK@ 3%-" {
        locked = true;
        repeating = true;
      })
      (mkExecBindWith "XF86AudioMute" "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle" {
        locked = true;
      })
      (mkExecBindWith "XF86AudioMicMute" "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle" {
        locked = true;
      })

      # Brightness
      (mkExecBindWith "XF86MonBrightnessDown" "brightnessctl -e4 -n2 set 5%-" {
        locked = true;
        repeating = true;
      })
      (mkExecBindWith "XF86MonBrightnessUp" "brightnessctl -e4 -n2 set 5%+" {
        locked = true;
        repeating = true;
      })

      # Playerctl
      (mkExecBindWith "XF86AudioPlay" "playerctl play-pause" { locked = true; })
      (mkExecBindWith "XF86AudioPause" "playerctl play-pause" { locked = true; })
      (mkExecBindWith "XF86AudioNext" "playerctl next" { locked = true; })
      (mkExecBindWith "XF86AudioPrev" "playerctl previous" { locked = true; })
      (mkExecBindWith "XF86AudioStop" "playerctl stop" { locked = true; })

      # 鼠标
      (mkBind (mkModKey "mouse:272") "hl.dsp.window.drag()" { mouse = true; })
      (mkBind (mkModKey "mouse:273") "hl.dsp.window.resize()" { mouse = true; })
    ];
  };
}
