{
  flake.modules.homeManager.dev-nix =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        nixfmt
        nixpkgs-review
        nixpkgs-vet
        nix-init
        nix-update
        nix-prefetch-github
      ];
    };
}
