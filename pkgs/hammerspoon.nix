{ mkMacApp }:

let
  version = "1.1.1";
in
mkMacApp {
  pname = "hammerspoon";
  inherit version;
  url = "https://github.com/Hammerspoon/hammerspoon/releases/download/${version}/Hammerspoon-${version}.zip";
  hash = "sha256-EbsckPr1Qn83x71P5+q5d0rkPh1csCDFswiNrDKEnvo=";
}
