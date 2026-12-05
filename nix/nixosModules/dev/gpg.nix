{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.dev.gpg;
  user = config.sys.user.name;
in
{
  options.sys.dev.gpg.enable = mkEnableOption "gpg";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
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
  };
}
