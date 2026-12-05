{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.virt =
    { pkgs, ... }:
    {
      virtualisation.libvirtd = {
        enable = true;
        qemu = {
          package = pkgs.qemu_kvm;
          runAsRoot = true;
          swtpm.enable = true;
        };
      };

      programs.virt-manager.enable = true;
      programs.dconf.enable = true;

      users.users.${user}.extraGroups = [
        "kvm"
        "qemu-libvirtd"
        "libvirtd"
      ];

      environment.persistence."/persist".directories = [
        "/var/lib/libvirt"
        "/var/lib/qemu"
      ];
    };
}
