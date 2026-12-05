{
  config,
  inputs,
  lib,
  ...
}:
let
  mkNixosNode =
    {
      hostname,
      configuration,
      system ? "x86_64-linux",
      sshUser ? config.meta.user,
    }:
    {
      inherit hostname sshUser;
      user = "root";
      fastConnection = false;
      autoRollback = true;
      magicRollback = true;

      profiles.system.path = inputs.deploy-rs.lib.${system}.activate.nixos configuration;
    };

  scrubDeploy =
    deploy:
    deploy
    // {
      nodes = lib.mapAttrs (
        _: node:
        node
        // {
          profiles = lib.mapAttrs (
            _: profile:
            profile
            // {
              path = builtins.unsafeDiscardStringContext (toString profile.path);
            }
          ) (node.profiles or { });
        }
      ) (deploy.nodes or { });
    };
in
{
  options.flake.deploy = lib.mkOption {
    type = lib.types.attrsOf lib.types.anything;
    default = { };
    description = "deploy-rs deployment configuration.";
  };

  config = {
    flake.deploy.nodes.handsonic = mkNixosNode {
      hostname = "handsonic";
      configuration = config.flake.nixosConfigurations.handsonic;
    };

    perSystem =
      { system, ... }:
      {
        checks.deploy-schema =
          (inputs.deploy-rs.lib.${system}.deployChecks (scrubDeploy config.flake.deploy)).deploy-schema;
      };
  };
}
