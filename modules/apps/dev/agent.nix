{ inputs, ... }:
{
  flake.modules.homeManager.agent =
    { pkgs, ... }:
    let
      llmAgents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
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
