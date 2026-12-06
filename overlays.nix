{
  lib,
  pkgs-unstable,
  ...
}:
let
  unstablePackages = builtins.filter (line: line != "") (
    lib.splitString "\n" (builtins.readFile ./unstable.txt)
  );
in
{
  nixpkgs.overlays = [
    (
      final: prev:
      builtins.listToAttrs (
        map (x: {
          name = x;
          value = pkgs-unstable.${x};
        }) unstablePackages
      )
    )
  ];
}
