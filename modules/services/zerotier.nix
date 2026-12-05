{
  flake.modules.nixos.zerotier = {
    services.zerotierone = {
      enable = true;
      joinNetworks = [
        "ec98eddfd4694f42"
      ];
    };
  };
}
