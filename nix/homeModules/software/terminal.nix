{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.home.software.terminal;
in
{
  options.home.software.terminal.enable = mkEnableOption "terminal";

  config = mkIf cfg.enable {
    programs.ghostty = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        window-save-state = "never";
      };
    };
  };
}
