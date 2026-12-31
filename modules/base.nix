{
  flake.modules.homeManager.base =
    { config, ... }:
    {
      home.username = "clement";
      home.homeDirectory = "/home/clement";

      # Do not change this when updating Home Manager: read the release notes first.
      home.stateVersion = "25.05";

      home.sessionPath = [ "$HOME/.local/bin" ];

      home.sessionVariables = {
        PKG_CONFIG_PATH = "${config.home.profileDirectory}/lib/pkgconfig";
      };

      # Let Home Manager install and manage itself.
      programs.home-manager.enable = true;
    };
}
