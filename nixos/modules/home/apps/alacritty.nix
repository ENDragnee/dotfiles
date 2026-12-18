{ ... }:
{
  # Package only: the config is the repo's alacritty/ dir, linked through
  # links.txt. With no `settings`, home-manager writes no alacritty.toml.
  programs.alacritty.enable = true;
}
