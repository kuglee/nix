{ config, pkgs, ... }:

let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;

  # Open the screen contents in nvim
  screenInNvim = key: [
    "${key}=write_screen_file:paste"
    "chain=text:\\x01 nvim \\n"
  ];

  # On macOS, Cmd+letter has to send the control characters itself
  darwinKeybinds = screenInNvim "cmd+f" ++ [
    "cmd+shift+c=copy_to_clipboard"
    "cmd+a=text:\\x01"
    "cmd+b=text:\\x02"
    "cmd+c=text:\\x03"
    "cmd+d=text:\\x04"
    "cmd+e=text:\\x05"
    "cmd+g=text:\\x07"
    "cmd+h=text:\\x08"
    "cmd+i=text:\\x09"
    "cmd+j=text:\\x0A"
    "cmd+k=text:\\x0B"
    "cmd+l=text:\\x0C"
    "cmd+m=text:\\x0D"
    "cmd+n=text:\\x0E"
    "cmd+o=text:\\x0F"
    "cmd+p=text:\\x10"
    "cmd+q=text:\\x11"
    "cmd+r=text:\\x12"
    "cmd+s=text:\\x13"
    "cmd+u=text:\\x15"
    "cmd+x=text:\\x18"
    "cmd+y=text:\\x19"
    "cmd+z=text:\\x1A"
  ];

  # On Linux, Cmd already is Ctrl (altwin:ctrl_win in hyprland.lua)
  linuxKeybinds = screenInNvim "ctrl+f" ++ [
    "ctrl+v=paste_from_clipboard"
  ];
in
{
  programs.ghostty = {
    enable = true;
    # On macOS, ghostty-bin is installed by nix-darwin
    package = if isDarwin then null else pkgs.ghostty;

    settings = {
      # Update settings
      auto-update = "off";

      # Theme configuration
      theme = "light:TokyoNight Day,dark:TokyoNight";

      # Window settings
      window-padding-color = "extend-always";

      # Font configuration
      font-family = "Monaspace Neon NF";
      font-family-bold = "Monaspace Xenon NF";
      font-family-italic = "Monaspace Radon NF";
      font-family-bold-italic = "Monaspace Krypton NF";

      # The following are optional settings for more balanced font weight
      font-style = "Medium";
      font-style-bold = "Regular";
      font-style-italic= "Italic";
      font-style-bold-italic = "Bold";

      # see: https://github.com/githubnext/monaspace?tab=readme-ov-file#coding-ligatures
      font-feature = "ss01, ss02, ss03, ss04, ss05, ss06, ss07, ss08, ss09, cv01 2, cv31 1, cv10";

      font-size = 12;
      adjust-cell-height = 10;

      # Shell integration
      shell-integration-features = "ssh-env, no-cursor";

      # Cursor settings
      cursor-style = "block";
      cursor-style-blink = false;

      # Split window settings
      unfocused-split-opacity = 1;

      # Mouse behavior
      mouse-hide-while-typing = true;

      # Keybindings
      keybind = if isDarwin then darwinKeybinds else linuxKeybinds;
    };
  };
}
