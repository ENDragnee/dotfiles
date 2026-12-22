{
  pkgs,
  lib,
  ...
}:
{
  home.packages =
    with pkgs;
    [
      # Core CLI & File Utils
      fastfetch
      htop
      yazi
      trash-cli
      lsd
      ncdu
      btop
      ripgrep
      jq
      yq-go
      eza
      fzf
      zoxide
      tree
      file
      glow
      tldr
      dwt1-shell-color-scripts
      kitty
      ghostty-bin # the ghostty package is Linux-only
      qbittorrent
      qalculate-gtk
      ngrok

      # Archives & Downloaders
      zip
      unzip
      p7zip
      xz
      zstd
      yt-dlp
      spotdl
      aria2

      # Media & Fun
      vlc-bin
      ani-cli
      picard
      chess-tui
      stockfish

      # Git & Terminal Multiplexing
      zellij
      gh
      tmux

      # Networking & Diagnostics
      iperf3
      dnsutils
      nmap
      socat
      mtr
      ipcalc
      iftop

      # Essential Dev Tools
      git
      ffmpeg
      gnumake
      gcc
      nodejs_24
      bun
      pnpm
      yarn
      go
      python3
      lua
      stylua
      tree-sitter
      gnupg
      openssl
      android-tools
      antigravity-cli
      # antigravity-ide
      opencode
      claude-code
      nest-cli
      sops
      age
      t3code
      bend

      # Cross-Platform Apps / Browsers (if available/needed)
      #brave
      #discord
      #obs-studio
      #qbittorrent
      #vlc

      # Essential Fonts (Cross-platform compatible)
      nerd-fonts.hack
      nerd-fonts.fira-mono
      nerd-fonts.fira-code
      liberation_ttf
      nerd-fonts.jetbrains-mono
    ]
    ++ (
      with pkgs;
      lib.optionals stdenv.hostPlatform.isLinux [
        # Keep Linux-only utilities strictly bounded here if you share configurations
        wl-clipboard
        libsecret
      ]
    );
}
