{ mkMacApp }:

let
  version = "27";
in
mkMacApp {
  pname = "sf-symbols";
  inherit version;
  url = "https://devimages-cdn.apple.com/design/resources/download/SF-Symbols-${version}.dmg";
  hash = "sha256-+CcO24kOZpWTgthDLDhGmvNfCxtOavlrT41bhFlX16I=";
}
