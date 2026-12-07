{
  fetchurl,
  appimageTools,
}:
let
  pname = "modrinth";
  version = "0.24.0";
  src = fetchurl {
    url = "https://github.com/modrinth/code/releases/download/v0.24.0/Modrinth.App_0.24.0_amd64.AppImage";
    sha256 = "0ns3sg16knbjiv8g4h6srvs8k1mh871v9q6xqar7lqi957lxwg0a";
  };
in
appimageTools.wrapType2 {
  inherit pname version src;
  extraPkgs = pkgs: [
    pkgs.libgpg-error
  ];
  extraInstallCommands = ''
    # Install a desktop entry
    mkdir -p $out/share/applications

    cat > $out/share/applications/modrinth.desktop <<EOF
    [Desktop Entry]
    Type=Application
    Name=Modrinth
    Comment=Modrinth Minecraft Launcher
    Exec=${pname}
    Icon=applications-games
    Terminal=false
    Categories=Game;
    EOF
  '';
  meta = {
    description = "Modrinth App";
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
