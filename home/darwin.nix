{ lib, ... }:

{
  home.homeDirectory = "/Users/kuglee";

  imports = [
    ./common.nix
    ./hammerspoon
    ./keyboard-layout.nix
  ];

  # On Linux, xdg.userDirs does this
  home.activation.createProjectsFolder = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "$HOME/Projects"
  '';
}
