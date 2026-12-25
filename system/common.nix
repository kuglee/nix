# System settings shared by macOS and NixOS
{ inputs, lib, pkgs, ... }:

let
  ideaWithPlugins =
    (inputs.nix-jetbrains-plugins.lib.buildIdeWithPlugins pkgs pkgs.intellij-idea [
      "IdeaVIM"
      "com.github.erotourtes.harpoon"
      "com.vermouthx.xcode-theme"
      "com.jetbrains.php"
    ]).overrideAttrs (old: {
      disallowedReferences = [ ];
    });
in
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  # Packages for both systems. The ones for a single system are in hosts/
  environment.systemPackages = with pkgs; [
    # Basics
    git
    neovim
    ripgrep
    btop
    lazygit
    yazi
    tree-sitter

    # Media
    ffmpeg
    imagemagick
    mediainfo
    yt-dlp
    rtorrent

    # Development
    ideaWithPlugins
    mkcert
    stylua
    swiftformat
    phpantom-lsp
    elmPackages.elm
    elmPackages.elm-format
    elmPackages.elm-optimize-level-2
  ];

  fonts.packages = [ pkgs.monaspace ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      # e.g. "2026.3", used for the settings folder name
      intellijVersion = lib.versions.majorMinor ideaWithPlugins.version;
    };
  };
}
