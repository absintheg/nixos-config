{
  pkgs,
  lib,
  inputs,
  modulesPath,
  ...
}:
{
  image.fileName = "custom-nixos.iso";
  isoImage.volumeID = "CUSTOM_NIXOS";
  isoImage.edition = "custom";
  isoImage.showConfiguration = lib.mkDefault false;

  imports = [
    (modulesPath + "/installer/cd-dvd/installation-cd-graphical-base.nix")

    ../modules/common.nix
    ../modules/bluetooth.nix
    ../modules/audio.nix
    ../modules/ssh.nix
  ];

  boot.zfs.forceImportRoot = false;
  boot.supportedFilesystems = [ "ntfs" ];

  environment.systemPackages = with pkgs; [
    firefox
    alacritty
    keepassxc
    gparted
    pciutils
    usbutils
    vlc
  ];

  specialisation = {
    plasma.configuration = {
      imports = [ ../modules/plasma.nix ];
      isoImage.showConfiguration = true;
      isoImage.configurationName = "KDE Plasma";
    };
    niri.configuration = {
      imports = [ ../modules/niri.nix ];
      isoImage.showConfiguration = true;
      isoImage.configurationName = "Niri";
    };
  };

  services.cloudflare-warp.enable = true;

  # Quad9 DNS
  networking.nameservers = [
    "9.9.9.9"
    "149.112.112.112"
  ];

  systemd.tmpfiles.settings."desktop-config" = {
    "/home/nixos/.config" = {
      d = {
        user = "nixos";
        group = "users";
        mode = "0755";
      };
      "C+" = {
        argument = "${inputs.desktop-config}/.config";
        user = "nixos";
        group = "users";
      };
    };
  };
}
