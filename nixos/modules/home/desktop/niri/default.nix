{ ... }:
{
  # The niri config is plain KDL in the repo's niri/ dir, linked live to
  # ~/.config/niri through links.txt (modules/home/dotfiles.nix), so it is the
  # same on NixOS and on other distros. Nothing here generates niri config.

  # niri saves to `screenshot-path` (niri/custom.kdl) and, if the directory is
  # missing, never answers the org.gnome.Shell.Screenshot D-Bus call. Each lost
  # reply desyncs niri's reply queue, breaking every portal screenshot
  # (flameshot, gradia) until niri restarts.
  systemd.user.tmpfiles.rules = [ "d %h/Pictures/Screenshots 0755 - - -" ];
}
