{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.audio =
    { pkgs, ... }:
    {
      services.pulseaudio.enable = false;

      # Pipewire
      services.pipewire = {
        enable = true;

        # 主音频服务器
        audio.enable = true;
        # 管理器
        wireplumber.enable = true;
        # 兼容
        alsa = {
          enable = true;
          support32Bit = true;
        };
        pulse.enable = true;
      };

      environment.systemPackages = with pkgs; [
        pamixer
        pavucontrol
      ];

      environment.persistence."/persist".directories = [
        "/var/lib/alsa"
      ];

      home-manager.users.${user}.imports = [ config.flake.modules.homeManager.audio ];
    };

  flake.modules.homeManager.audio =
    { pkgs, ... }:
    {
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
}
