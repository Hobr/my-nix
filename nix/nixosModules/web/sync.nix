{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.sys.web.sync;
  user = config.sys.user.name;
in
{
  options.sys.web.sync.enable = mkEnableOption "sync";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      # Syncthing
      services.syncthing = {
        enable = true;
      };
    };
  };
}
