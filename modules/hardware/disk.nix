{ config, inputs, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.persist = {
    imports = [ inputs.impermanence.nixosModules.impermanence ];

    environment.persistence."/persist" = {
      hideMounts = true;
      directories = [
        "/var/log"
        "/var/lib"
        "/etc"
        "/root"
      ];
    };
  };

  flake.modules.nixos.disk-tools = {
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
