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
            "--locale=zh-cn"
          ];
        };
        mutableExtensionsDir = false;

        profiles.default = {
          enableExtensionUpdateCheck = false;
          enableUpdateCheck = false;
          enableMcpIntegration = true;
        };
      };

      # pnpm
      programs.pnpm.enable = true;

      home.packages = with pkgs; [
        python3
        nodejs

        nixd
      ];
    };
}
