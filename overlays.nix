{
  pkgs-unstable,
  ...
}:
let
  unstablePackages = [
    # "opencode"
    "niri"
    "neovim"
    "heroic"
    "epic-games-launcher"
    "nixos-firewall-tool"
    "dux-shell"
    "jan"
  ];

  secondOverlay = (
    final: prev: {
    }
  );

  makeUnstableOverlay =
    pkgNames:
    (
      final: prev:
      builtins.listToAttrs (
        map (x: {
          name = x;
          value = pkgs-unstable.${x};
        }) pkgNames
      )
    );
in
{
  nixpkgs.overlays = [
    secondOverlay
    (makeUnstableOverlay unstablePackages)
  ];
}
