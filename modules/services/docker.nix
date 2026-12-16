{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.docker =
    { pkgs, ... }:
    {
      virtualisation.docker = {
        enable = true;
        enableOnBoot = false;
        autoPrune.enable = true;
        storageDriver = "overlay2";
        daemon.settings = {
          experimental = true;
          live-restore = true;
          registry-mirrors = [ "https://docker.m.daocloud.io" ];
        };
      };

      environment.systemPackages = with pkgs; [
        compose2nix
      ];

      users.users.${user}.extraGroups = [ "docker" ];

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/docker";
          mode = "0710";
        }
      ];

      home-manager.users.${user}.imports = [ config.flake.modules.homeManager.docker ];
    };

  flake.modules.homeManager.docker = {
    programs.lazydocker = {
      enable = true;
      settings = {
        gui.returnImmediately = true;
        commandTemplates.dockerCompose = "docker compose";
        logs = {
          timestamps = true;
          since = "60m";
          tail = "200";
        };
      };
    };
  };
}
