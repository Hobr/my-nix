{
  inputs,
  lib,
  ...
}:
{
  options.flake.diskoConfigurations = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.deferredModule;
    default = { };
    description = "Disko disk layout configurations.";
  };

  config = {
    flake.modules.nixos.disko = {
      imports = [ inputs.disko.nixosModules.disko ];

      fileSystems."/persist".neededForBoot = true;
      fileSystems."/boot".options = [
        "x-systemd.automount"
        "x-systemd.idle-timeout=60"
      ];
    };
  };
}
