{
  pkgs,
  inputs,
  lib,
  ...
}:
{
  boot.supportedFilesystems = [
    "ntfs"
    "exfat"
    "vfat"
  ];
  boot.kernelPackages =
    lib.mkDefault
      (import inputs.nixpkgs-kernel {
        system = pkgs.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      }).linuxPackages_latest;

  environment.systemPackages = with pkgs; [
    librewolf
    firefox
    wezterm
    ghostty
    alacritty
    foot
    qbittorrent
    keepassxc
    gparted
    vlc
    obsidian
    vscode
    zed-editor
    baobab
    pavucontrol
    easyeffects
    gimp
    brightnessctl
    proton-vpn
    xdg-dbus-proxy
    xdg-utils

    ntfs3g
    exfatprogs
    dosfstools
  ];

  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      noto-fonts
      cantarell-fonts
      nerd-fonts.lilex
      nerd-fonts.jetbrains-mono
      # jetbrains-mono
      # nerd-fonts.terminess-ttf
      # nerd-fonts.iosevka
      # nerd-fonts.hack
      # nerd-fonts.profont
      # nerd-fonts.cousine
    ];
  };

  programs = {
    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
        extraPkgs =
          pkgs': with pkgs'; [
            # Required for Epic Games Launcher
            libgpg-error
          ];
      };
    };
  };

  boot.loader.efi = {
    canTouchEfiVariables = true;
    efiSysMountPoint = "/boot";
  };
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    efiInstallAsRemovable = false;
    theme = "${pkgs.kdePackages.breeze-grub}/grub/themes/breeze";
  };

  networking.networkmanager = {
    enable = true;
    # Proton VPN's OpenVPN backend imports its config via NetworkManager's
    # OpenVPN plugin, which is not installed by default on NixOS.
    plugins = [ pkgs.networkmanager-openvpn ];
  };

  # Quad9 DNS
  networking.nameservers = [
    "9.9.9.9"
    "149.112.112.112"
  ];

  # For dual booting along with windows
  time.hardwareClockInLocalTime = true;

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us,ara";
    variant = "";
    options = "grp:win_space_toggle";
  };

  services.flatpak.enable = true;

  zramSwap.enable = true;

  hardware.i2c.enable = true;
}
