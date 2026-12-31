{ inputs, config, ... }:
{
  flake.homeConfigurations.clement = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = import inputs.nixpkgs {
      system = "x86_64-linux";
      config.allowUnfree = true;
    };

    modules = with config.flake.modules.homeManager; [
      base
      packages
      zsh
      shell-tools
      nixvim
      zen
    ];
  };
}
