{ pkgs, inputs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };
  # programs.claude-desktop.enable = true;
  programs.steam.enable = true;
  programs.dconf.enable = true;
  programs.kdeconnect.enable = true;
  programs.fish.enable = true;
  # NixOS defines ls/ll/l aliases in /etc/fish/config.fish, which fish sources
  # after conf.d, so they override the lsd aliases in fish/conf.d/dotfiles.fish.
  # A null value drops the default alias.
  environment.shellAliases = {
    ls = null;
    ll = null;
    l = null;
  };
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
    zlib
    fuse3
    icu
    nss
    openssl
    curl
    expat
  ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    tldr
    libmtp
    m17n_db
    adwaita-icon-theme
    inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.claude-desktop-fhs
  ];
  # environment.plasma6.excludePackages = with pkgs.kdePackages; [
  #   konsole # Terminal emulator
  #   plasma-browser-integration # Browser integration extension host
  #   # elisa # Music player
  #   # kate # Text editor
  #   # okular # Document / PDF viewer
  #   # gwenview # Image viewer
  #   # ark # Archive manager
  #   # spectacle # Screenshot tool
  #   # khelpcenter # Help viewer
  #   # krdp # Remote desktop server
  # ];
}
