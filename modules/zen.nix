{ inputs, ... }:
{
  flake.modules.homeManager.zen = {
    imports = [ inputs.zen-browser.homeModules.default ];

    programs.zen-browser = {
      enable = true;
    };
  };
}
