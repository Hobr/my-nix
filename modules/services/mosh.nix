{
  flake.modules.nixos.mosh =
    { pkgs, ... }:
    {
      programs.mosh.enable = true;
      services.logind.settings.Login.KillUserProcesses = false;
      environment.systemPackages = [ pkgs.mosh ];
    };
}
