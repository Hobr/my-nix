{
  flake.modules.homeManager.im =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        telegram-desktop
        qq
        wechat
      ];

      # Discord
      programs.vesktop = {
        enable = true;
        mutableSettings = true;
        vencord.mutableSettings = true;
        settings = {
          minimizeToTray = true;
          tray = true;
          hardwareVideoAcceleration = true;
        };
      };
    };
}
