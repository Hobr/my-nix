{
  flake.modules.homeManager.browser =
    { pkgs, ... }:
    {
      # Chrome
      home.packages = [
        (pkgs.google-chrome.override {
          commandLineArgs = [
            "--enable-features=Vulkan,DefaultANGLEVulkan,VulkanFromANGLE,AcceleratedVideoDecodeLinuxGL,AcceleratedVideoEncoder,VaapiOnNvidiaGPUs,VaapiIgnoreDriverChecks,PlatformHEVCDecoderSupport"
            "--ignore-gpu-blocklist"
            "--enable-zero-copy"
            "--use-gl=angle"
            "--use-angle=vulkan"
            "--password-store=gnome-libsecret"
          ];
        })
      ];

      home.sessionVariables = {
        BROWSER = "google-chrome";
        MOZ_USE_XINPUT2 = "1";
      };

      # Firefox
      programs.firefox = {
        enable = false;
        package = pkgs.firefox-bin;

        languagePacks = [
          "zh-CN"
          "en-US"
        ];

        # https://mozilla.github.io/policy-templates/
        policies = {
          # Updates & Background Services
          AppAutoUpdate = false;
          BackgroundAppUpdate = false;

          # Feature Disabling
          DisableFirefoxStudies = true;
          DisablePocket = true;

          # UI and Behavior
          DontCheckDefaultBrowser = true;
          HardwareAcceleration = true;

          FirefoxHome = {
            Pocket = false;
            Snippets = false;
          };

          UserMessaging = {
            ExtensionRecommendations = false;
            SkipOnboarding = true;
          };
        };
      };
    };
}
