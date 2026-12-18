{ pkgs, ... }:
{
  # gnome-keyring is the Secret Service provider (org.freedesktop.secrets).
  # libsecret, browsers, Electron apps (Claude, Slack, Obsidian...) and the
  # flatpak Secret portal all store their sessions and passwords here.
  services.gnome.gnome-keyring.enable = true;
  # Unlock the login keyring with the SDDM login password.
  security.pam.services.sddm.enableGnomeKeyring = true;

  # GTK keyring/SSH/GPG manager.
  programs.seahorse.enable = true;

  # SSH keys: gnome-keyring enables gcr-ssh-agent (SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/gcr/ssh).
  # GPG: GTK passphrase prompt with a "save in password manager" option.
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = false; # gcr-ssh-agent owns SSH_AUTH_SOCK
    pinentryPackage = pkgs.pinentry-gnome3;
  };

  # Pin Claude Desktop (claude-desktop-debian flake) to libsecret instead of
  # relying on Chromium's desktop detection, which does not know niri.
  environment.sessionVariables.CLAUDE_PASSWORD_STORE = "gnome-libsecret";

  environment.systemPackages = [
    pkgs.libsecret # secret-tool
  ];
}
