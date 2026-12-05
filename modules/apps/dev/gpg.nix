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
        pinentry.package = pkgs.pinentry-gnome3;
      };
    };
}
