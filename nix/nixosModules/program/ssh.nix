{
  config,
  options,
  lib,
  ...
}:
with lib;
let
  cfg = config.sys.program.ssh;
in
{
  options.sys.program.ssh = {
    enable = mkEnableOption "enable";
    user = mkOption {
      type = types.str;
      default = "kanade";
      description = "user";
    };
  };

  config = mkIf cfg.enable {
    services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };
  };
}
