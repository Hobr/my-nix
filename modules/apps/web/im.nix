{
  flake.modules.homeManager.im =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        telegram-desktop
        qq
        wechat
        discord
      ];
    };
}
