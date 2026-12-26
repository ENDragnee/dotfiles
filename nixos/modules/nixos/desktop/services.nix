{ ... }:
{
  # services.desktopManager.plasma6.enable = true;
  # services.displayManager.plasma-login-manager.enable = true;
  services.displayManager.defaultSession = "niri";
  services.printing.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true;
  services.libinput.enable = true;
}
