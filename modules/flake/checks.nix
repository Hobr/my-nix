{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      formatter = pkgs.nixfmt-tree;

      checks = {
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
