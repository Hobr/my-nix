{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.disk.device;
  user = config.sys.user.name;
in
{
  options.sys.disk.device.enable = mkEnableOption "enable";

  config = mkIf cfg.enable {
    # SSD Trim
    services.fstrim = {
      enable = true;
      interval = "weekly";
    };

    # Btrfs Scrub
    services.btrfs.autoScrub = {
      enable = true;
      fileSystems = [
        "/nix"
        "/home"
        "/persist"
      ];
      interval = "weekly";
    };

    # GVFS
    services.gvfs.enable = true;
    services.tumbler.enable = true;

    # 挂载
    services.udisks2 = {
      enable = true;
      mountOnMedia = true;
    };

    home-manager.users.${user} = {
      services.udiskie = {
        enable = true;
        automount = true;
        notify = true;
        tray = "never";
      };

      home.packages = with pkgs; [
        ddrescue
      ];
    };
  };
}
