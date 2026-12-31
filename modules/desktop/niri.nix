{ pkgs, pkgs-unstable, ... }:
{
  imports = [
    ./wm.nix
  ];

  programs.niri.enable = true;
  programs.dux-shell = {
    enable = true;
    package = pkgs-unstable.dux-shell;
    systemd.enable = false;
  };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    wl-clipboard
  ];
}
