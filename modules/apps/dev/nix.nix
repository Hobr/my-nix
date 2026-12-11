{
  flake.modules.homeManager.dev-nix =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        nixfmt
        nix-tree
        nvd
        nixpkgs-review
        nixpkgs-vet
        nix-init
        nix-update
        nix-prefetch-github
      ];
    };
}
