{
  flake.modules.nixos.ld =
    { pkgs, ... }:
    {
      programs.nix-ld = {
        enable = true;
        libraries = with pkgs; [
          libsecret
          glib
        ];
      };
    };
}
