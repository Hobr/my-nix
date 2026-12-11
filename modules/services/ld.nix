{
  flake.modules.nixos.ld =
    { pkgs, ... }:
    {
      programs.nix-ld = {
        enable = true;
        libraries = with pkgs; [
          stdenv.cc.cc.lib
          zlib
          zstd
          openssl
          curl
          icu
          libxml2
          libsecret
          glib
        ];
      };
    };
}
