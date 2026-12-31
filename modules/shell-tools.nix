{
  flake.modules.homeManager.shell-tools = {
    programs.direnv.enable = true;

    programs.atuin = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        dialect = "us";
        style = "compact";
        inline_height = 15;
      };
    };

    programs.starship = {
      enable = true;
    };
  };
}
