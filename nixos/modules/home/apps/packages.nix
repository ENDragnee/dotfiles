{
  pkgs,
  inputs,
  ...
}:
{
  home.packages = with pkgs; [
    # --- Browsers ---
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    brave

    # --- Terminals & Shell ---
    xterm
    kitty
    ghostty
    zellij
    fastfetch
    yazi
    lsd
    zoxide
    fzf
    ripgrep
    jq
    yq-go
    glow
    dwt1-shell-color-scripts

    # --- Wayland & Desktop Utilities ---
    wl-clipboard
    xwayland-satellite
    xdg-utils
    polkit_gnome
    fuzzel
    wdisplays
    pwvucontrol
    qpwgraph
    grim
    slurp
    flameshot
    hyprpicker
    gradia

    # --- GUI Apps ---
    nemo-with-extensions
    papers
    qalculate-gtk
    telegram-desktop
    discord
    vlc
    qbittorrent
    veracrypt
    gparted
    gnome-disk-utility
    xarchiver
    bulky

    # --- Media, Fun & CLI Apps ---
    ffmpeg
    yt-dlp
    ani-cli
    spotdl
    chess-tui
    stockfish
    picard
    unrar

    # --- Development & AI ---
    gh
    sops
    gcc
    gnumake
    nodejs_24
    python314
    bun
    pnpm
    go
    rustup
    lua
    tree-sitter
    stylua
    distrobox
    antigravity-cli
    opencode
    claude-code

    # --- Archives & Core CLI Utils ---
    zip
    unzip
    xz
    p7zip
    zstd
    file
    which
    tree
    gnused
    gnutar
    gawk
    gnupg
    openssl
    android-tools

    # --- Networking & Remote Access ---
    mtr
    iperf3
    dnsutils
    aria2
    socat
    nmap
    ipcalc
    linux-wifi-hotspot
    wlvncc

    # --- System Monitoring & Diagnostics ---
    btop
    btdu
    iotop
    iftop
    nethogs
    strace
    ltrace
    lsof
    sysstat
    lm_sensors
    ethtool
    pciutils
    usbutils

    # --- Fonts ---
    nerd-fonts.hack
    nerd-fonts.fira-mono
    nerd-fonts.fira-code
    liberation_ttf

    # --- Theming (GTK & Qt6) ---
  ];
}
