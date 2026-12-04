{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.home.dev.gpg;
in
{
  options.home.dev.gpg.enable = mkEnableOption "gpg";

  config = mkIf cfg.enable {
    programs.gpg = {
      enable = true;
    };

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
