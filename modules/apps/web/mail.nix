{
  flake.modules.homeManager.mail = {
    programs.thunderbird = {
      enable = true;
      profiles.hobr = {
        isDefault = true;
      };
      settings = { };
    };
  };
}
