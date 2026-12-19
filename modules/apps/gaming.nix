{ config, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.gaming =
    { pkgs, ... }:
    {
      # Steam + Proton
      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
        gamescopeSession.enable = true;
        protontricks.enable = true;
        extraCompatPackages = with pkgs; [
          proton-ge-bin
        ];
      };

      # SteamOS 内核配置
      boot.kernel.sysctl = {
        "kernel.sched_cfs_bandwidth_slice_us" = 3000;
        "net.ipv4.tcp_fin_timeout" = 5;
        "kernel.split_lock_mitigate" = 0;
        "vm.max_map_count" = 2147483642;
      };

      # Gamescope
      programs.gamescope = {
        enable = true;
        capSysNice = true;
      };

      # GameMode
      programs.gamemode = {
        enable = true;
        enableRenice = true;
        settings = {
          general = {
            renice = 10;
            inhibit_screensaver = 1;
          };
          custom = {
            start = "${pkgs.libnotify}/bin/notify-send 'GameMode' 'GameMode started'";
            end = "${pkgs.libnotify}/bin/notify-send 'GameMode' 'GameMode ended'";
          };
        };
      };

      users.users.${user}.extraGroups = [ "gamemode" ];

      home-manager.users.${user}.imports = [ config.flake.modules.homeManager.gaming ];
    };

  flake.modules.homeManager.gaming =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        (bottles.override { removeWarningPopup = true; })
      ];

      programs.mangohud = {
        enable = true;
        settings = {
          legacy_layout = false;
          position = "top-left";
          toggle_hud = "Shift_R+F12";
          fps = true;
          frametime = true;
          frame_timing = true;
          gpu_stats = true;
          gpu_temp = true;
          gpu_power = true;
          vram = true;
          cpu_stats = true;
          cpu_temp = true;
          cpu_power = true;
          ram = true;
          gamemode = true;
        };
      };
    };
}
