{ lib, ... }:
{
  flake.modules.homeManager.gpg =
    { pkgs, ... }:
    {
      programs.gpg.enable = true;

      home.packages = with pkgs; [
        sops
        sequoia-sq
        (lib.hiPrio sequoia-chameleon-gnupg)
      ];

      services.gpg-agent = {
        enable = true;
        defaultCacheTtl = 7200;
        maxCacheTtl = 28800;
        enableFishIntegration = true;
        pinentry.package = pkgs.pinentry-gnome3;
      };
    };
}
