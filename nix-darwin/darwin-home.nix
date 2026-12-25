{
  config,
  lib,
  ...
}:
{
  imports = [
    # Shared with NixOS
    ../nixos/modules/home/dotfiles.nix # links the configs listed in ../links.txt
    ../nixos/modules/home/shell/direnv.nix
    ../nixos/modules/home/shell/fish.nix
    ../nixos/modules/home/shell/git.nix
    ../nixos/modules/home/apps/alacritty.nix
    ../nixos/modules/home/apps/spicetify.nix
    ../nixos/modules/home/editor/nvchad # Lua in ../nvim/lua/custom

    # macOS only
    ./modules/home-manager/fish.nix
    ./modules/home-manager/packages.nix
    ./modules/home-manager/rust.nix
    ./modules/home-manager/spicetify.nix
  ];

  home.username = "mastwal";
  home.homeDirectory = "/Users/mastwal";

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/bin"
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    TERMINAL = "kitty";
  };

  dotfiles.path = "${config.home.homeDirectory}/Work/dotfiles";

  dotfiles.nvchad = {
    java.enable = true;
    prose.enable = true;
    latex.enable = true;
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  home.stateVersion = "25.11";
}
