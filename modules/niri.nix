{ pkgs, lib, ... }:

lib.mkMerge [
  {
    programs.niri.enable = true;
    programs.dux-shell.enable = true;

    environment.systemPackages = with pkgs; [
      xwayland-satellite
      wl-clipboard
    ];
  }
  (import ./wm.nix { inherit pkgs; })
]
