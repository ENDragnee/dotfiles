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
      # Store HTTPS credentials in gnome-keyring.
      credential.helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
    };
  };
}
