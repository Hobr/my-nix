{ config, inputs, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.gaming =
    { pkgs, ... }:
    {
      imports = [ inputs.nix-gaming.nixosModules.platformOptimizations ];

      # Steam + Proton
      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
        gamescopeSession.enable = true;
        platformOptimizations.enable = true;
        extraCompatPackages = with pkgs; [
          proton-ge-bin
        ];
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
