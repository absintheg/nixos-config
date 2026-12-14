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
  extraInstallCommands = ''
    # Install a desktop entry
    mkdir -p $out/share/applications

    cat > $out/share/applications/heroic-beta.desktop <<EOF
    [Desktop Entry]
    Type=Application
    Name=Heroic Games Launcher (Beta)
    Comment=Heroic Games Launcher (Beta)
    Exec=${pname}
    Icon=com.heroicgameslauncher.hgl
    Terminal=false
    Categories=Game;
    EOF
  '';
  meta = {
    description = "Heroic Games Launcher (Beta)";
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
