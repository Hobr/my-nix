{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.sys.web.mail;
  user = config.sys.user.name;
in
{
  options.sys.web.mail.enable = mkEnableOption "mail";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.thunderbird = {
        enable = true;
        profiles.hobr = {
          isDefault = true;
        };
        settings = { };
      };
    };
  };
}
