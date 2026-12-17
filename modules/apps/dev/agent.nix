{ inputs, ... }:
{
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

      home.packages = [
        llmAgents.antigravity-cli
        llmAgents.antigravity-hub
        llmAgents.codegraph
        llmAgents.tokscale
      ];
    };
}
