{ config, inputs, ... }:
let
  inherit (config.meta) user;
in
{
  flake.modules.nixos.agent = {
    imports = [ inputs.codex-desktop-linux.nixosModules.default ];

    programs.codexDesktopLinux.enable = true;

    home-manager.users.${user}.imports = [ config.flake.modules.homeManager.agent ];
  };

  flake.modules.homeManager.agent =
    { pkgs, ... }:
    let
      llmPkgs = import inputs.llm-agents.inputs.nixpkgs {
        inherit (pkgs.stdenv.hostPlatform) system;
      };
      llmAgents = (inputs.llm-agents.overlays.shared-nixpkgs llmPkgs llmPkgs).llm-agents;
    in
    {
      programs.pi-coding-agent = {
        enable = true;
        package = llmAgents.pi;
      };

      home.packages = with llmAgents; [
        antigravity-cli
        antigravity-hub
        codex
        orca
        codegraph
        tokscale
      ];
    };
}
