{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (config.meta) user;

  btrfsOpts = [
    "ssd"
    "discard=async"
    "noatime"
    "space_cache=v2"
    "compress=zstd:1"
  ];

  btrfsLuksLayout = {
    disko.devices = {
      disk = {
        main = {
          type = "disk";
          device = lib.mkDefault "/dev/disk/by-id/nvme-SAMSUNG_MZVLQ512HALU-00000_S4Y4NX0R766083";
          content = {
            type = "gpt";
            partitions = {
              boot = {
                size = "1G";
                type = "EF00";
                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [
                    "umask=0077"
                    "noatime"
                    "nosuid"
                    "nodev"
                    "noexec"
                  ];
                };
              };

              lvm = {
                size = "100%";
                content = {
                  type = "lvm_pv";
                  vg = "system";
                };
              };
            };
          };
        };

        extra = {
          type = "disk";
          device = lib.mkDefault "/dev/disk/by-id/nvme-Samsung_SSD_980_1TB_S649NL0TC89379F";
          content = {
            type = "gpt";
            partitions = {
              lvm = {
                size = "100%";
                content = {
                  type = "lvm_pv";
                  vg = "system";
                };
              };
            };
          };
        };
      };

      lvm_vg.system = {
        type = "lvm_vg";
        lvs.root = {
          size = "100%FREE";
          content = {
            type = "luks";
            name = "luksroot";
            settings = {
              allowDiscards = true;
              bypassWorkqueues = true;
            };
            content = {
              type = "btrfs";
              extraArgs = [ "-f" ];
              mountpoint = "/btrfs";
              mountOptions = btrfsOpts ++ [ "subvolid=5" ];

              subvolumes = {
                "@nix" = {
                  mountpoint = "/nix";
                  mountOptions = btrfsOpts;
                };

                "@home" = {
                  mountpoint = "/home";
                  mountOptions = btrfsOpts;
                };

                "@persist" = {
                  mountpoint = "/persist";
                  mountOptions = btrfsOpts;
                };

                "@data" = {
                  mountpoint = "/data";
                  mountOptions = btrfsOpts;
                };

                "@snapshots" = { };

                "@swap" = {
                  mountpoint = "/.swapvol";
                  mountOptions = [ "noatime" ];
                  swap.swapfile.size = "16G";
                };
              };
            };
          };
        };
      };

      nodev."/" = {
        fsType = "tmpfs";
        mountOptions = [
          "size=8G"
          "mode=755"
        ];
      };
    };
  };
in
{
  options.flake.diskoConfigurations = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.deferredModule;
    default = { };
    description = "Disko disk layout configurations.";
  };

  config = {
    flake.diskoConfigurations.default = btrfsLuksLayout;

    flake.modules.nixos.disko-btrfs-luks = {
      imports = [
        inputs.disko.nixosModules.disko
        btrfsLuksLayout
      ];

      fileSystems."/persist".neededForBoot = true;
      fileSystems."/boot".options = [
        "x-systemd.automount"
        "x-systemd.idle-timeout=60"
      ];
      systemd.tmpfiles.rules = [ "d /data 0755 ${user} users -" ];
      services.btrbk.instances.btrbk.settings.volume."/btrfs".subvolume."@data" = { };
    };
  };
}
