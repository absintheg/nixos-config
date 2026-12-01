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
    (modulesPath + "/installer/cd-dvd/installation-cd-graphical-calamares.nix")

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
      imports = [ ../modules/desktop/plasma.nix ];

      isoImage.showConfiguration = true;
      isoImage.configurationName = "KDE Plasma";

      # Following config copied from:
      # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix

      services.desktopManager.plasma6.enableQt5Integration = false;

      services.displayManager = {
        plasma-login-manager.enable = true;
        autoLogin = {
          enable = true;
          user = "nixos";
        };
      };

      environment.plasma6.excludePackages = [
        # Optional wallpapers that add 126 MiB to the graphical installer
        # closure. They will still need to be downloaded when installing a
        # Plasma system, though.
        pkgs.kdePackages.plasma-workspace-wallpapers
      ];

      # Avoid bundling an entire MariaDB installation on the ISO.
      programs.kde-pim.enable = false;
    };
    niri.configuration = {
      imports = [ ../modules/desktop/niri.nix ];

      isoImage.showConfiguration = true;
      isoImage.configurationName = "Niri";

      security.pam.services.sddm.allowNullPassword = true;

      services.xserver.displayManager.lightdm.enable = false;
    };
  };

  services.cloudflare-warp.enable = true;

  # Quad9 DNS
  networking.nameservers = [
    "9.9.9.9"
    "149.112.112.112"
  ];

  systemd.tmpfiles.settings."desktop-items" =
    let
      # Comes from documentation.nix when xserver and nixos.enable are true.
      manualDesktopFile = "/run/current-system/sw/share/applications/nixos-manual.desktop";
    in
    {
      "/home/nixos/Desktop".d = {
        user = "nixos";
        group = "users";
        mode = "0755";
      };
      "/home/nixos/Desktop/nixos-manual.desktop"."L+".argument = manualDesktopFile;
      "/home/nixos/Desktop/gparted.desktop"."L+".argument =
        "${pkgs.gparted}/share/applications/gparted.desktop";
      "/home/nixos/Desktop/calamares.desktop"."L+".argument =
        "${pkgs.calamares-nixos}/share/applications/calamares.desktop";
    };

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
