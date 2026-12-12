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
        lazydocker
      ];

      users.users.${user}.extraGroups = [ "docker" ];

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/docker";
          mode = "0710";
        }
      ];
    };
}
