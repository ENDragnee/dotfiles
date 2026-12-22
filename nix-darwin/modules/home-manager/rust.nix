{
  lib,
  pkgs,
  ...
}:
let
  rustup = "${pkgs.rustup}/bin/rustup";
in
{
  # rustup as on NixOS, so projects can pin a version with rust-toolchain.toml.
  # Editor side (rustaceanvim, clippy on save, lldb) is in nvim/lua/custom.
  home.packages = [ pkgs.rustup ];

  # Binaries from `cargo install`.
  home.sessionPath = [ "$HOME/.cargo/bin" ];

  # The gcc in packages.nix shadows Apple's cc on PATH and cannot find system
  # libraries ("ld: library not found for -liconv"). Always use Apple's tools.
  home.file.".cargo/config.toml".text = ''
    [target.aarch64-apple-darwin]
    linker = "/usr/bin/cc"

    [env]
    CC_aarch64_apple_darwin = "/usr/bin/cc"
    CXX_aarch64_apple_darwin = "/usr/bin/c++"
  '';

  # Install stable on a new machine and add missing components. Never updates an
  # existing toolchain (run `rustup update`), and being offline is not fatal.
  home.activation.rustToolchain = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if ! ${rustup} default >/dev/null 2>&1; then
      run ${rustup} default stable || warnEcho "rustup: could not install the stable toolchain"
    fi
    rustComponents="$(${rustup} component list --installed 2>/dev/null || true)"
    for component in clippy rustfmt rust-src rust-analyzer; do
      if ! grep -q "^$component" <<<"$rustComponents"; then
        run ${rustup} component add "$component" || warnEcho "rustup: could not add $component"
      fi
    done
  '';
}
