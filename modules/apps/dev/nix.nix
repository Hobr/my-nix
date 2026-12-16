{
  flake.modules.homeManager.dev-nix =
    { pkgs, ... }:
    {
      programs.nix-init = {
        enable = true;
        settings = {
          nixpkgs = "flake:nixpkgs";
          commit = false;
        };
      };

      home.packages = with pkgs; [
        nixfmt
        nix-tree
        dix
        nixpkgs-review
        nixpkgs-vet
        nix-update
        nurl
      ];
    };
}
