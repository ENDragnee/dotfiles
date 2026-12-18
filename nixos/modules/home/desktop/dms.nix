{ inputs, ... }:
{
  imports = [
    # No inputs.dms.homeModules.niri: it generates ~/.config/niri/config.kdl,
    # which now lives in the repo (niri/config.kdl) and includes DMS's files.
    inputs.dms.homeModules.dank-material-shell
  ];

  programs.dank-material-shell = {
    enable = true;
    # dgop.package = dgop.packages.${pkgs.stdenv.hostPlatform.system}.default;
    systemd = {
      enable = true;
      restartIfChanged = true;
    };
    enableSystemMonitoring = true;
    enableVPN = true;
    enableDynamicTheming = true;
    enableAudioWavelength = true;
    enableCalendarEvents = true;
    enableClipboardPaste = true;

    # Local plugins. No `settings` here: setting any would make the module
    # take over plugin_settings.json and wipe settings of UI-installed plugins.
    plugins.asusKeyboardSync.src = ./dms-plugins/asusKeyboardSync;
    plugins.readMode.src = ./dms-plugins/readMode;

    clipboardSettings = {
      maxHistory = 1000;
      maxEntrySize = 5242880;
      autoClearDays = 1;
      clearAtStartup = false;
      disabled = false;
      disableHistory = false;
      disablePersist = true;
    };
  };
}
