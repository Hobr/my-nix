{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.persist = {
    environment.persistence."/persist" = {
      enable = true;
      hideMounts = true;
      files = [
        "/etc/machine-id"
        "/etc/adjtime"
      ];
      directories = [
        "/var/log"
        "/var/lib/nixos"
        "/var/lib/systemd"
        "/root"
      ];
    };
  };

  flake.modules.nixos.disk-tools = { pkgs, ... }: {
    # SSD Trim
    services.fstrim = {
      enable = true;
      interval = "weekly";
    };

    # Btrfs Scrub
    services.btrfs.autoScrub = {
      enable = true;
      fileSystems = [ "/nix" ];
      interval = "weekly";
    };

    environment.systemPackages = with pkgs; [
      compsize
      btdu
    ];

    # SMART
    services.smartd = {
      enable = true;
      autodetect = true;
    };

    # GVFS
    services.gvfs.enable = true;
    services.tumbler.enable = true;

    # 挂载
    services.udisks2 = {
      enable = true;
      mountOnMedia = true;
    };

    environment.persistence."/persist".directories = [
      "/var/lib/btrfs"
      "/var/lib/udisks2"
    ];

    home-manager.users.${user}.imports = [ config.flake.modules.homeManager.disk-tools ];
  };

  flake.modules.homeManager.disk-tools =
    { pkgs, ... }:
    {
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
}
