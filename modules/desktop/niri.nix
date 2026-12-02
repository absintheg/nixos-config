{ pkgs, ... }:
{
  imports = [
    ./wm.nix
  ];

  programs.niri.enable = true;
  programs.dux-shell.enable = true;

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    wl-clipboard
  ];
}
