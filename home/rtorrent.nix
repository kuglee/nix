{ config, pkgs, ... }:

let
  downloadDir = if pkgs.stdenv.hostPlatform.isDarwin then "~/Movies" else "~/Videos";
in
{
  programs.rtorrent = {
    enable = true;
    extraConfig = ''
      execute.throw = sh,-c,"mkdir -p ~/.local/state/rtorrent/sessions ${downloadDir}"
      directory.default.set = ${downloadDir}/
      session = ~/.local/state/rtorrent/sessions
    '';
  };
}
