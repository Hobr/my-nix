{ config, inputs, ... }:
let
  nixpkgsConfig = {
    allowUnfree = true;
    allowBroken = true;
    permittedInsecurePackages = [
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
      "ventoy-gtk3-1.1.18"
    ];
  };

  overlays = [
    inputs.nix-vscode-extensions.overlays.default
    inputs.chinese-fonts-overlay.overlays.default
    config.flake.overlays.modifications
  ];
in
{
  perSystem =
    { system, ... }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system overlays;
        config = nixpkgsConfig;
      };
    };

  flake.modules.nixos.nixpkgs = {
    imports = [ inputs.chaotic.nixosModules.default ];

    nixpkgs = {
      config = nixpkgsConfig;
      inherit overlays;
    };
  };
}
