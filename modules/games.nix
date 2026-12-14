{
  pkgs,
  ...
}:
let
  _modrinth = pkgs.callPackage ../packages/modrinth-appimage.nix;
  heroic-beta = pkgs.callPackage ../packages/heroic-beta.nix;
  heroic-stable = (
    pkgs.heroic.override {
      extraPkgs =
        pkgs': with pkgs'; [
          mangohud
          gamescope
          gamemode
        ];
    }
  );
in
{
  environment.systemPackages =
    with pkgs;
    [
      lutris
      mangohud
      umu-launcher
      prismlauncher
      epic-games-launcher
      gnome-2048
      kdePackages.blinken
      kdePackages.khangman
      kdePackages.kirigami-addons
      kdePackages.kapman
      kdePackages.kpat
      kdePackages.kmines
      kdePackages.kblocks
      kdePackages.knights
      kdePackages.ktuberling
    ]
    ++ [
      heroic-beta
      heroic-stable
      # modrinth
    ];

  programs.gamescope.enable = true;
  programs.gamemode.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
}
