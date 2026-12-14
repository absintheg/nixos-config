{
  fetchurl,
  appimageTools,
}:
let
  pname = "heroic-beta";
  version = "0.24.0";
  src = fetchurl {
    url = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/download/v3.0.0-beta.3/Heroic-3.0.0-beta.3-linux-x86_64.AppImage";
    sha256 = "088wb4ahm9583ncv2gbkih2brvh9v7d4jkpwk913dm39y9jyhw62";
  };
in
appimageTools.wrapType2 {
  inherit pname version src;
  meta = {
    description = "Heroic Games Launcher";
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
