{ pkgs, ... }:

{
  home.homeDirectory = "/home/kuglee";

  home.packages = [
    pkgs.wl-clipboard
    pkgs.hyprlauncher
  ];

  imports = [
    ./common.nix
    ./hyprland
    ./keyboard-layout-linux.nix
    ./waybar.nix
  ];

  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    # Not used
    desktop = null;
    music = null;
    publicShare = null;
    templates = null;
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "brave-browser.desktop";
      "x-scheme-handler/http" = "brave-browser.desktop";
      "x-scheme-handler/https" = "brave-browser.desktop";
      "image/png" = "qimgv.desktop";
      "image/jpeg" = "qimgv.desktop";
      "image/webp" = "qimgv.desktop";
      "image/gif" = "qimgv.desktop";
    };
  };
}
