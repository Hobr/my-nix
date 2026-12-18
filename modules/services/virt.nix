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
        onBoot = "ignore";
        onShutdown = "shutdown";
        qemu = {
          package = pkgs.qemu_kvm;
          runAsRoot = true;
          swtpm.enable = true;
          vhostUserPackages = [ pkgs.virtiofsd ];
        };
      };

      virtualisation.spiceUSBRedirection.enable = true;

      networking.firewall.trustedInterfaces = [ "virbr0" ];

      environment.systemPackages = with pkgs; [
        freerdp
      ];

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
        "/var/lib/swtpm-localca"
      ];

      # 关闭 VM 镜像目录 CoW
      systemd.tmpfiles.rules = [
        "d /var/lib/libvirt/images 0711 root root -"
        "h /var/lib/libvirt/images - - - - +C"
        "L+ /var/lib/libvirt/images/virtio-win.iso - - - - ${pkgs.virtio-win.src}"
        "d /var/lib/swtpm-localca 0750 tss tss -"
      ];
    };
}
