{ lib, ... }:
{
  options.meta = {
    user = lib.mkOption {
      type = lib.types.str;
      default = "kanade";
      description = "Primary user name.";
    };

    homeDirectory = lib.mkOption {
      type = lib.types.str;
      default = "/home/kanade";
      description = "Primary user home directory.";
    };

    stateVersion = lib.mkOption {
      type = lib.types.str;
      default = "27.05";
      description = "NixOS and Home Manager state version.";
    };
  };
}
