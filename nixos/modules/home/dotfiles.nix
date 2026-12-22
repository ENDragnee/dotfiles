{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.dotfiles;

  # links.txt at the repo root is shared with ./link-dotfiles.sh, which does
  # the same linking on distros without home-manager.
  entries = lib.pipe (builtins.readFile ../../../links.txt) [
    (lib.splitString "\n")
    (map lib.trim)
    (lib.filter (line: line != "" && !lib.hasPrefix "#" line))
    (map (line: lib.filter (word: word != "") (lib.splitString " " line)))
    # Tagged no-home-manager: a home-manager module builds that config instead.
    (lib.filter (words: !lib.elem "no-home-manager" (lib.drop 2 words)))
    (lib.filter (
      words: !(pkgs.stdenv.hostPlatform.isDarwin && lib.elem "linux-only" (lib.drop 2 words))
    ))
  ];
in
{
  options.dotfiles.path = lib.mkOption {
    type = lib.types.str;
    default = "${config.home.homeDirectory}/real/projects/my-projects/dotfiles";
    description = ''
      Absolute path of the live dotfiles checkout. Entries in links.txt point
      here (not into the store), so edits apply without a rebuild and programs
      that rewrite their own config (DMS) write straight into the repo.
    '';
  };

  config.home.file = lib.listToAttrs (
    map (
      words:
      let
        src = lib.elemAt words 0;
        dest = lib.elemAt words 1;
      in
      lib.nameValuePair dest {
        source = config.lib.file.mkOutOfStoreSymlink "${cfg.path}/${src}";
      }
    ) entries
  );
}
