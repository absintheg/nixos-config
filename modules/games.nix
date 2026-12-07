{
  pkgs,
  ...
}:
let
  _modrinth = pkgs.callPackage ../packages/modrinth-appimage.nix;
in
{
  environment.systemPackages =
    with pkgs;
    [
      (heroic.override {
        extraPkgs =
          pkgs': with pkgs'; [
            mangohud
            gamescope
            gamemode
          ];
      })
      lutris
      mangohud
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
