pkgs: {
  deadnix = "${pkgs.deadnix}/bin/deadnix --fail .";
  statix = "${pkgs.statix}/bin/statix check .";
}
