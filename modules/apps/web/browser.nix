{
  flake.modules.homeManager.browser =
    { pkgs, ... }:
    {
      # Chrome
      home.packages = [
        (pkgs.google-chrome.override {
          commandLineArgs = [
            "--enable-features=WaylandWindowDecorations,AcceleratedVideoDecodeLinuxGL,AcceleratedVideoEncoder,VaapiOnNvidiaGPUs,VaapiIgnoreDriverChecks,PlatformHEVCDecoderSupport"
            "--ignore-gpu-blocklist"
            "--enable-zero-copy"
            "--use-gl=angle"
            "--use-angle=gl"
            "--password-store=gnome-libsecret"
          ];
        })
      ];

      home.sessionVariables = {
        BROWSER = "google-chrome";
      };
    };
}
