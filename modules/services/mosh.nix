{
  flake.modules.nixos.mosh = {
    programs.mosh.enable = true;
    services.logind.settings.Login.KillUserProcesses = false;
  };
}
