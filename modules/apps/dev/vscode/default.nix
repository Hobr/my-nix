{
  flake.modules.homeManager.vscode =
    { pkgs, ... }:
    {
      imports = [
        ./_extensions.nix
        ./_settings.nix
      ];

      # Visual Studio Code
      programs.vscode = {
        enable = true;
        package = pkgs.vscode.override {
          commandLineArgs = [
            "--password-store=gnome-libsecret"
            "--enable-wayland-ime"
            "--wayland-text-input-version=3"
          ];
        };
        mutableExtensionsDir = false;

        profiles.default = {
          enableExtensionUpdateCheck = false;
          enableUpdateCheck = false;
          enableMcpIntegration = true;
        };
      };

      home.packages = with pkgs; [
        nano
        poppler-utils

        python3
        nodejs

        nixd
      ];
    };
}
