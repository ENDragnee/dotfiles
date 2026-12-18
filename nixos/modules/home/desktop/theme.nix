{
  config,
  pkgs,
  lib,
  ...
}:
let
  font = config.gtk.font;
  icons = config.gtk.iconTheme;
  # Qt 6 QFont::toString() form, as Plasma writes it to kdeglobals.
  qtFont = size: "${font.name},${toString size},-1,5,400,0,0,0,0,0,0,0,0,0,0,1";

  # kdeglobals for Qt apps on the KDE flatpak runtime (they ignore qt6ct).
  # DMS's DankMatugen.colors is already in kdeglobals format; add font and
  # icons. A repeated [General] group is fine: KConfig merges the keys.
  colorScheme = "${config.xdg.dataHome}/color-schemes/DankMatugen.colors";
  kdeglobals = "${config.xdg.configHome}/kdeglobals";
  kdeglobalsExtra = pkgs.writeText "kdeglobals-extra" ''

    [General]
    font=${qtFont font.size}
    fixed=${qtFont font.size}
    menuFont=${qtFont font.size}
    toolBarFont=${qtFont font.size}
    smallestReadableFont=${qtFont 10}

    [WM]
    activeFont=${qtFont font.size}

    [Icons]
    Theme=${icons.name}
  '';
  syncKdeglobals = pkgs.writeShellScript "sync-kdeglobals" ''
    set -eu
    [ -f "${colorScheme}" ] || exit 0
    tmp="$(mktemp "${kdeglobals}.XXXXXX")"
    cat "${colorScheme}" ${kdeglobalsExtra} >"$tmp"
    mv -f "$tmp" "${kdeglobals}"
  '';
in
{
  # Colors come from DMS dynamic theming (matugen): it writes
  # ~/.config/gtk-{3,4}.0/dank-colors.css on top of adw-gtk3 and the qt6ct
  # palette/icon theme in qt{5,6}ct.conf. Those files stay DMS-owned.

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };
  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "oomox-gruvbox-dark";
      package = pkgs.gruvbox-dark-icons-gtk;
    };
    font = {
      name = "FiraCode Nerd Font";
      size = 12;
      package = pkgs.nerd-fonts.fira-code;
    };
    # adw-gtk3 is GTK3-only; a GTK4 theme would also overwrite DMS's gtk-4.0/gtk.css.
    gtk4.theme = null;
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };
  # Flatpak sandboxes see ~/.local/share/icons but not ~/.nix-profile, so link
  # the icon theme there too (see modules/nixos/services/flatpak.nix).
  xdg.dataFile."icons/${icons.name}".source = "${icons.package}/share/icons/${icons.name}";

  # qt5ct/qt6ct.conf stay DMS-owned (it edits them in place), but DMS only sets
  # icon_theme when an icon theme is picked in its settings; with "System
  # Default" a stale value sticks. Keep Qt on the GTK icon theme.
  home.activation.qtctIconTheme = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    for f in "${config.xdg.configHome}/qt5ct/qt5ct.conf" "${config.xdg.configHome}/qt6ct/qt6ct.conf"; do
      [ -f "$f" ] && [ ! -L "$f" ] || continue
      if grep -q '^icon_theme=' "$f"; then
        run sed -i 's|^icon_theme=.*|icon_theme=${icons.name}|' "$f"
      elif grep -q '^\[Appearance\]' "$f"; then
        run sed -i '/^\[Appearance\]/a icon_theme=${icons.name}' "$f"
      fi
    done
  '';

  # Rebuild kdeglobals whenever DMS regenerates its colors (wallpaper change,
  # light/dark switch), and once at login.
  systemd.user.services.sync-kdeglobals = {
    Unit.Description = "Rebuild kdeglobals from DMS colors";
    Service = {
      Type = "oneshot";
      ExecStart = "${syncKdeglobals}";
    };
    Install.WantedBy = [ "default.target" ];
  };
  systemd.user.paths.sync-kdeglobals = {
    Unit.Description = "Watch DMS color scheme for kdeglobals";
    Path.PathChanged = colorScheme;
    Install.WantedBy = [ "default.target" ];
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct"; # installs qt5ct + qt6ct
  };

  # qtct sets "qt5ct"; DMS only accepts gtk3/qt6ct and Qt 6 apps need qt6ct to
  # read the DMS palette from qt6ct.conf.
  home.sessionVariables.QT_QPA_PLATFORMTHEME = lib.mkForce "qt6ct";
}
