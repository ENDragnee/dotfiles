{ config, ... }:
let
  # Theme choices live in home-manager (modules/home/desktop/theme.nix);
  # read them from there so the sandboxes follow the host.
  hm = config.home-manager.users.end;
in
{
  # Sandboxes only see fonts from system packages: flatpak maps
  # /run/current-system/sw/share/X11/fonts to /run/host/fonts and binds the
  # store paths behind it. Home-manager fonts (~/.nix-profile) never get in.
  fonts.fontDir.enable = true;
  fonts.packages = [ hm.gtk.font.package ];

  services.flatpak = {
    enable = true;

    # Keep nixos-rebuild fast; update Flatpaks in the background or manually
    update.onActivation = false;
    update.auto = {
      enable = true;
      onCalendar = "weekly";
    };

    # Set to true once you've verified everything you want is listed below
    uninstallUnmanaged = false;

    # Make flatpak apps look like the DMS shell. Colors follow the wallpaper:
    # DMS (matugen) rewrites the files exposed here on every wallpaper change.
    #  - GTK4/libadwaita: ~/.config/gtk-4.0/gtk.css imports dank-colors.css.
    #  - GTK3: DMS patches its own copy of adw-gtk3 in ~/.local/share/themes,
    #    which shadows the static org.gtk.Gtk3theme.adw-gtk3-dark extension.
    #  - Qt on the KDE runtime: the KDE platform theme reads ~/.config/kdeglobals,
    #    which theme.nix rebuilds from DMS's DankMatugen color scheme.
    # xdg-config/* and xdg-data/* paths are also mirrored into each app's
    # ~/.var/app/<id> dirs, which is where sandboxed GTK/Qt look first.
    # Icon/cursor themes and settings.ini are symlinks into the store, hence
    # /nix/store:ro. Theme names and font reach apps via the settings portal.
    overrides.settings.global = {
      Context.filesystems = [
        "xdg-config/gtk-3.0:ro"
        "xdg-config/gtk-4.0:ro"
        "xdg-config/kdeglobals:ro"
        "xdg-data/themes:ro"
        "xdg-data/icons:ro"
        "/nix/store:ro"
      ];
      Environment = {
        # The host's QT_QPA_PLATFORMTHEME=qt6ct leaks in, but the KDE runtime
        # has no qt6ct plugin; its own KDE theme is what reads kdeglobals.
        QT_QPA_PLATFORMTHEME = "kde";
        XCURSOR_THEME = hm.home.pointerCursor.name;
        XCURSOR_SIZE = toString hm.home.pointerCursor.size;
      };
    };

    packages = [
      # --- Dev & Productivity ---
      "com.getpostman.Postman"
      "com.mongodb.Compass"
      "io.dbeaver.DBeaverCommunity"
      "md.obsidian.Obsidian"
      "org.gaphor.Gaphor"
      "org.libreoffice.LibreOffice"
      "org.kde.drawy"
      "re.sonny.Eloquent"

      # --- Communication & Privacy ---
      "com.slack.Slack"
      "com.protonvpn.www"
      "me.proton.Mail"
      "me.proton.Pass"

      # --- Gaming ---
      "com.usebottles.bottles"
      "net.lutris.Lutris"
      "net.davidotek.pupgui2" # ProtonUp-Qt
      # VulkanLayer extensions ship per runtime branch; match the GNOME bases
      # used by Bottles (GNOME 50 -> 25.08) and Lutris (GNOME 51 -> 26.08)
      "org.freedesktop.Platform.VulkanLayer.MangoHud//25.08"
      "org.freedesktop.Platform.VulkanLayer.MangoHud//26.08"

      # --- Media & Reading ---
      "com.obsproject.Studio"
      "com.obsproject.Studio.Plugin.OBSVkCapture"
      "com.github.taiko2k.tauonmb" # Tauon
      "com.github.johnfactotum.Foliate"
      "org.kde.kdenlive"
      "org.mixxx.Mixxx"
      "org.nomacs.ImageLounge"

      # --- Utilities & Theming ---
      "com.github.tchx84.Flatseal"
      "app.drey.KeyRack" # GTK4 viewer for keyring and per-flatpak secrets
      # "org.freedownloadmanager.Manager"
      "org.gnome.clocks"
      "org.gtk.Gtk3theme.adw-gtk3-dark"
    ];
  };
}
