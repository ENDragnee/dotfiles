{ inputs, lib, ... }:
{
  imports = [ inputs.niri.homeModules.niri ];

  programs.niri.settings = {
    binds = lib.mkForce { };
    layout.border.enable = true;
  };

  xdg.configFile."niri/custom.kdl".source = ./my-config.kdl;

  # niri saves to `screenshot-path` (my-config.kdl) and, if the directory is
  # missing, never answers the org.gnome.Shell.Screenshot D-Bus call. Each lost
  # reply desyncs niri's reply queue, breaking every portal screenshot
  # (flameshot, gradia) until niri restarts.
  systemd.user.tmpfiles.rules = [ "d %h/Pictures/Screenshots 0755 - - -" ];
}
