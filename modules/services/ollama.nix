{
  flake.modules.nixos.ollama =
    { pkgs, ... }:
    {
      services.ollama = {
        enable = true;
        package = pkgs.ollama-cuda;
      };

      environment.persistence."/persist".directories = [
        {
          directory = "/var/lib/private/ollama";
          mode = "0700";
        }
      ];
    };
}
