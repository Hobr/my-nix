{
  flake.modules.homeManager.docs =
    { pkgs, ... }:
    {
      programs.sioyek = {
        enable = true;
        bindings = { };
        config = { };
      };

      home.packages = with pkgs; [
        # 阅读
        foliate
        # 学习
        anki-bin
      ];
    };
}
