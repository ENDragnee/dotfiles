{ ... }:
{
  # GUI apps, the counterpart of nixos/modules/nixos/services/flatpak.nix.
  homebrew = {
    enable = true;

    # Keep darwin-rebuild fast and leave apps not listed here alone.
    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none";
    };

    brews = [ "pipx" ];

    casks = [
      # --- Dev & Productivity ---
      "dbeaver-community"
      "docker-desktop"
      "obsidian"
      "postman"
      "utm"

      # --- Browsers, Communication & Privacy ---
      "brave-browser"
      "protonvpn"
      "telegram"
      "thunderbird"
      "zen"

      # --- Media ---
      "obs"

      # --- Desktop Utilities ---
      "alfred"
      "karabiner-elements"
      "kde-connect"
      "maccy"
    ];
  };
}
