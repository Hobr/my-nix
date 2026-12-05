{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.io.audio;
  user = config.sys.user.name;
in
{
  options.sys.io.audio.enable = mkEnableOption "enable";

  config = mkIf cfg.enable {
    services.pulseaudio.enable = false;
    services.upower.enable = true;

    # Pipewire
    services.pipewire = {
      enable = true;

      # 主音频服务器
      audio.enable = true;
      # 管理器
      wireplumber.enable = true;
      # 兼容
      alsa.enable = true;
      pulse.enable = true;
    };

    environment.systemPackages = with pkgs; [
      pamixer
      pavucontrol
    ];

    home-manager.users.${user} = {
      # Playctl
      services.playerctld.enable = true;

      home.packages = with pkgs; [
        playerctl
        # GStreamer
        gst_all_1.gstreamer
        gst_all_1.gstreamer.dev
        gst_all_1.gst-libav
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
        gst_all_1.gst-plugins-bad
        gst_all_1.gst-plugins-ugly
        gst_all_1.gst-plugins-rs
        gst_all_1.gstreamermm
        gst_all_1.gst-editing-services
      ];
    };
  };
}
