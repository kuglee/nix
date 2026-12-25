{ pkgs, ... }:

{
  home.packages = [
    pkgs.grimblast

    (pkgs.writeShellApplication {
      name = "toggle-theme";
      runtimeInputs = [ pkgs.dconf ];
      text = ''
        key=/org/gnome/desktop/interface/color-scheme
        if [ "$(dconf read $key)" = "'prefer-dark'" ]; then
          dconf write $key "'prefer-light'"
        else
          dconf write $key "'prefer-dark'"
        fi
      '';
    })
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    # Hyprland itself is installed by programs.hyprland in configuration.nix
    package = null;
    portalPackage = null;
    extraConfig = builtins.readFile ./hyprland.lua;
  };
}
