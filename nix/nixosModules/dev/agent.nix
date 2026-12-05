{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.dev.agent;
  user = config.sys.user.name;

  antigravityHub = pkgs.inputs'.llm-agents.packages.antigravity-hub.overrideAttrs (
    let
      version = "2.38.0";
      release = "${version}-4725664708952064";
      sources = {
        x86_64-linux = {
          path = "linux-x64/Antigravity.tar.gz";
          hash = "sha256-fkq2mx5QdPr0OOxmkWvFoezjQFRH/h04FbIOve5P4Hs=";
        };
        aarch64-linux = {
          path = "linux-arm/Antigravity.tar.gz";
          hash = "sha256-1uGUuN0jeQP0T1chIZNZ1ate9VdnecbdkDhpqn2bqfY=";
        };
        aarch64-darwin = {
          path = "darwin-arm/Antigravity.zip";
          hash = "sha256-NuLZUsumgMOS9UxpSFIC69JTNsjnqG6eYkZ8xkVhHAc=";
        };
      };
      source = sources.${pkgs.stdenv.hostPlatform.system};
    in
    {
      inherit version;
      src = pkgs.fetchurl {
        url = "https://storage.googleapis.com/antigravity-public/antigravity-hub/${release}/${source.path}";
        inherit (source) hash;
      };
    }
  );
in
{
  options.sys.dev.agent.enable = mkEnableOption "agent";

  config = mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.pi-coding-agent = {
        enable = true;
        package = pkgs.inputs'.llm-agents.packages.pi;
      };

      home.packages = with pkgs.inputs'.llm-agents.packages; [
        antigravity-cli
        antigravityHub
        codegraph
        tokscale
      ];
    };
  };
}
