{
  flake.modules.nixos.bluetooth =
    { pkgs, ... }:
    {
      hardware.bluetooth = {
        enable = true;
        powerOnBoot = false;
        settings.General = {
          Experimental = true;
          KernelExperimental = true;
          FastConnectable = true;
        };
      };

      environment.systemPackages = [ pkgs.overskride ];

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/bluetooth";
          mode = "0700";
        }
      ];
    };
}
