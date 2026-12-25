{ lib, pkgs, ... }:
{
  # The Spicetify config itself is shared with NixOS (nixos/modules/home/apps/spicetify.nix).
  #
  # Home Manager copies apps to ~/Applications as writable files, so Spotify's
  # self-updater replaces the patched app with a stock one. Break the update
  # endpoints in the binary (same length, so offsets stay valid) and re-sign it,
  # because arm64 macOS refuses to run a binary whose signature does not match.
  programs.spicetify.extraCommands = lib.mkAfter ''
    spotifyBin="$out/Applications/Spotify.app/Contents/MacOS/Spotify"
    LC_ALL=C sed -i -E 's#desktop-update/v[0-9]#desktop-update/no#g' "$spotifyBin"
    if ! grep -aq 'desktop-update/no' "$spotifyBin"; then
      echo "Spotify update endpoint not found, cannot block self-updates" >&2
      exit 1
    fi
    ${lib.getExe' pkgs.darwin.sigtool "codesign"} -f -s - "$spotifyBin"
  '';
}
