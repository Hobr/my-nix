{ inputs, ... }:
{
  flake.overlays.modifications =
    final: _prev:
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
      source = sources.${final.stdenv.hostPlatform.system};
    in
    {
      antigravity-hub =
        inputs.llm-agents.packages.${final.stdenv.hostPlatform.system}.antigravity-hub.overrideAttrs
          {
            inherit version;
            src = final.fetchurl {
              url = "https://storage.googleapis.com/antigravity-public/antigravity-hub/${release}/${source.path}";
              inherit (source) hash;
            };
          };
    };
}
