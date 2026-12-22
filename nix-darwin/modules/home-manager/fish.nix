{ ... }:
{
  # On top of the shared fish setup (nixos/modules/home/shell/fish.nix). Aliases
  # and zoxide are in the repo's fish/conf.d/dotfiles.fish.
  programs.fish.interactiveShellInit = ''
    if test -d /opt/homebrew
      eval (/opt/homebrew/bin/brew shellenv)
    end
  '';
}
