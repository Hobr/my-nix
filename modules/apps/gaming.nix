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
      programs.gamescope.enable = true;

      # GameMode
      programs.gamemode = {
        enable = true;
        enableRenice = true;
      };

      users.users.${user}.extraGroups = [ "gamemode" ];

      environment.systemPackages = with pkgs; [
        mangohud
        protontricks
      ];
    };
}
