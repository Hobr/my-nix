{
  flake.modules.nixos.noctalia = {
    xdg.sounds.enable = true;
  };

  flake.modules.homeManager.noctalia = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
    };
  };
}
