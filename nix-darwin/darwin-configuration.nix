{ pkgs, ... }:

{
  imports = [
    ./modules/system/homebrew.nix
    ./modules/system/packages.nix
  ];
  # Necessary for using flakes on nix-darwin
  nix.settings.experimental-features = "nix-command flakes";
  nixpkgs.config.allowUnfree = true;
  nix.enable = false;
  # Enable fish as a valid system shell
  programs.fish.enable = true;
  users.users.mastwal = {
    name = "mastwal";
    home = "/Users/mastwal";
    shell = pkgs.fish;
  };
  # nix-darwin does not change the login shell of an existing user. Listing fish
  # in /etc/shells allows: chsh -s /run/current-system/sw/bin/fish
  environment.shells = [ pkgs.fish ];

  # Set system-wide, not in home-manager: fish/conf.d/dotfiles.fish decrypts the
  # secrets before config.fish loads home-manager's session variables.
  environment.variables.SOPS_AGE_KEY_FILE = "/Users/mastwal/.config/sops/age/keys.txt";

  # User that Homebrew (modules/system/homebrew.nix) runs as.
  system.primaryUser = "mastwal";

  # Used for backwards compatibility, please read the changelog before changing
  # $ darwin-rebuild changelog
  system.stateVersion = 5;

  # Configure Mac underlying hostname
  networking.hostName = "mastwal-mac";
  networking.computerName = "mastwal-mac";

  nixpkgs.hostPlatform = "aarch64-darwin";
}
