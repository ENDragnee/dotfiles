{ ... }:
{
  # Aliases and interactive setup live in the repo (fish/conf.d/dotfiles.fish),
  # linked through links.txt so other distros get them too. home-manager only
  # writes config.fish (session variables, direnv hook).
  programs.fish.enable = true;
}
