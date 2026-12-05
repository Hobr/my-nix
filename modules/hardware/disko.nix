{ inputs, lib, ... }:
let
  btrfsOpts = [
    "defaults"
    "ssd"
    "discard"
    "noatime"
    "space_cache=v2"
    "compress=zstd"
  ];

  btrfsLuksLayout = {
    disko.devices = {
      disk.main = {
        type = "disk";
        device = lib.mkDefault "/dev/nvme0n1";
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
                mountOptions = [ "umask=0077" ];
              };
            };

            luks = {
              size = "100%";
              content = {
                type = "luks";
                name = "luksroot";
                settings.allowDiscards = true;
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
        lvs = {
          swap = {
            size = "16G";
            content = {
              type = "swap";
              discardPolicy = "both";
            };
          };

          root = {
            size = "100%FREE";
            content = {
              type = "btrfs";
              extraArgs = [ "-f" ];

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
              };
            };
          };
        };
      };

      nodev."/" = {
        fsType = "tmpfs";
        mountOptions = [
          "defaults"
          "size=16G"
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
    };
  };
}
