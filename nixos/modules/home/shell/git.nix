{ pkgs, ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "ENDragnee";
        email = "mesfinmastwal@gmail.com";
      };
      init.defaultBranch = "main";
      # Store HTTPS credentials in the macOS Keychain or gnome-keyring.
      credential.helper =
        if pkgs.stdenv.hostPlatform.isDarwin then
          "osxkeychain"
        else
          "${pkgs.gitFull}/bin/git-credential-libsecret";
    };
  };
}
