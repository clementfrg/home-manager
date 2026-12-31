{ inputs, ... }:
{
  flake.modules.homeManager.packages =
    { pkgs, ... }:
    {
      home.packages =
        with pkgs;
        [
          zsh
          obsidian
          transmission_4-gtk
          pavucontrol
          prismlauncher
          appimage-run
          ripgrep
          valgrind
          alacritty
          networkmanagerapplet
          gnumake
          git
          feh
          discord
          kubectl
          bat
          zoxide
          eza
          blueman
          spotify
          btop
          tree
          dash
          man-pages
          chromium
          python3
          steam
          kubernetes-helm-wrapped
          thunderbird
          criterion
          criterion.dev
          pkg-config
          evince
          ltrace
          dunst
          graphviz
          autoconf
          automake
          libtool
          autoconf-archive
          jellyfin-media-player
          inetutils
          lombok
          playerctl
          nwg-displays
          eww
          grim
          satty
          jdk21
          slurp
          cmake
          bear
          #clang-tools
          inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.claude-desktop
          inputs.claude-code.packages.${pkgs.stdenv.hostPlatform.system}.claude-code
          element-desktop
          gopls
          nodejs
          pipx
          rust-analyzer
          typescript
          typescript-language-server
        ]
        ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

      fonts.fontconfig.enable = true;
    };
}
