{ pkgs, pkgs-unstable, ... }:
{
  imports = [
    ./wm.nix
  ];

  programs.niri.enable = true;
  programs.dux-shell.enable = true;
  programs.dux-shell.package = pkgs-unstable.dux-shell;

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    wl-clipboard
  ];
}
