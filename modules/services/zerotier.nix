{
  flake.modules.nixos.zerotier = {
    services.zerotierone = {
      enable = true;
      joinNetworks = [
        "ec98eddfd4694f42"
      ];
    };

    environment.persistence."/persist".directories = [
      {
        directory = "/var/lib/zerotier-one";
        mode = "0700";
      }
    ];
  };
}
