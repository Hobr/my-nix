{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      formatter = pkgs.nixfmt-tree;

      devShells.default = pkgs.mkShellNoCC {
        packages = with pkgs; [
          nixfmt
          deadnix
          statix
          nil
          nh
          sops
          age
          ssh-to-age
          disko
          deploy-rs
        ];
      };

      checks = {
        fmt = pkgs.runCommand "fmt-check" { } ''
          find ${self} -name '*.nix' -exec ${pkgs.nixfmt}/bin/nixfmt --check {} +
          touch $out
        '';

        deadnix = pkgs.runCommand "deadnix-check" { } ''
          cd ${self}
          ${pkgs.deadnix}/bin/deadnix --fail .
          touch $out
        '';

        statix = pkgs.runCommand "statix-check" { } ''
          cd ${self}
          ${pkgs.statix}/bin/statix check .
          touch $out
        '';
      };
    };
}
