{ config, lib, ... }:
{
  options.meta = {
    user = lib.mkOption {
      type = lib.types.str;
      default = "kanade";
      description = "Primary user name.";
    };

    uid = lib.mkOption {
      type = lib.types.int;
      default = 1000;
      description = "Primary user UID.";
    };

    homeDirectory = lib.mkOption {
      type = lib.types.str;
      default = "/home/${config.meta.user}";
      description = "Primary user home directory.";
    };

    stateVersion = lib.mkOption {
      type = lib.types.str;
      default = "27.05";
      description = "NixOS and Home Manager state version.";
    };

    git = {
      name = lib.mkOption {
        type = lib.types.str;
        default = "Hobr";
        description = "Git user name.";
      };

      email = lib.mkOption {
        type = lib.types.str;
        default = "mail@hobr.site";
        description = "Git user email.";
      };

      signingKey = lib.mkOption {
        type = lib.types.str;
        default = "FA76BF63A9A6F0EC";
        description = "Git OpenPGP signing key ID.";
      };
    };

    proxy = {
      host = lib.mkOption {
        type = lib.types.str;
        default = "127.0.0.1";
        description = "Local proxy host.";
      };

      port = lib.mkOption {
        type = lib.types.port;
        default = 7891;
        description = "Local proxy port.";
      };
    };
  };
}
