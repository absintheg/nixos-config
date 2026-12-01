{
  pkgs,
  mumble ? pkgs.mumble,
}:
pkgs.symlinkJoin {
  name = "mumble-wrapped";
  paths = [ mumble ];

  nativeBuildInputs = [ pkgs.makeWrapper ];

  postBuild = ''
    wrapProgram $out/bin/mumble \
      --set DISABLE_RTKIT 1
  '';
}
