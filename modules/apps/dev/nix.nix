{
  flake.modules.homeManager.dev-nix =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        nixfmt
        nix-tree
        dix
        nixpkgs-review
        nixpkgs-vet
        nix-init
        nix-update
        nurl
      ];
    };
}
