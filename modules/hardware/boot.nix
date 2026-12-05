{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos = {
    bootvine = {
      services.bootvine.enable = true;
    };

    boot-systemd = {
      boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
        timeout = 3;
      };
    };

    boot-secure =
      { pkgs, ... }:
      {
        imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];

        environment.systemPackages = with pkgs; [ sbctl ];

        boot.loader = {
          efi.canTouchEfiVariables = true;
          timeout = 3;
          systemd-boot.enable = lib.mkForce false;
        };

        boot.lanzaboote = {
          enable = true;
          autoGenerateKeys.enable = true;
          configurationLimit = 4;
          pkiBundle = "/etc/secureboot";

          autoEnrollKeys = {
            enable = true;
            autoReboot = true;
          };

          measuredBoot = {
            enable = true;
            pcrs = [
              0
              4
              7
            ];
          };
        };

        environment.persistence."/persist".directories = [
          "/etc/secureboot"
          "/etc/sbctl"
          "/var/lib/sbctl"
        ];
      };

    tpm = {
      security.tpm2 = {
        enable = true;
        tctiEnvironment.enable = true;
        pkcs11.enable = true;
        abrmd.enable = true;
      };

      boot.initrd = {
        availableKernelModules = [
          "tpm"
          "tpm_tis"
          "tpm_crb"
        ];
        systemd.tpm2.enable = true;
      };

      users.users.${user}.extraGroups = [ "tss" ];

      environment.persistence."/persist".directories = [
        {
          directory = "/etc/tpm2_pkcs11";
          group = "tss";
          mode = "2770";
        }
        "/var/lib/pcrlock.d"
        "/var/lib/tpm2-tss"
        "/var/lib/tpm2-udev-trigger"
      ];
    };
  };
}
