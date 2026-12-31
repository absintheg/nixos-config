{
  pkgs,
  lib,
  config,
  util,
  ...
}:
{
  imports = [
    ./desktop-hardware.nix

    ../modules/user.nix
    ../modules/common.nix
    ../modules/common-dev.nix
    ../modules/nvidia.nix
    ../modules/games.nix
    ../modules/native.nix
    ../modules/bluetooth.nix
    ../modules/audio.nix
    ../modules/ssh.nix
    ../modules/pasteblock.nix

    (util.mkConditionalModule ../modules/desktop/niri.nix (!config.isSpecialisation))
  ];

  specialisation = {
    # eac.configuration = {
    #   imports = [ ../modules/desktop/plasma.nix ];
    #   hardware.nvidia.open = lib.mkForce false;
    # };
    plasma.configuration = {
      imports = [ ../modules/desktop/plasma.nix ];
    };
  };

  environment.systemPackages =
    with pkgs;
    [
      # jan
      murmur
      blender
      piper
      krita
      wineWow64Packages.stable
    ]
    ++ [
      (pkgs.callPackage ../packages/mumble-no-rtkit.nix { })
      config.boot.kernelPackages.kernel.dev
    ];

  systemd.tmpfiles.rules = [
    "d /usr/lib 0755 root root -"
    "L+ /usr/lib/modules - - - - /run/current-system/sw/lib/modules"
    "L+ /etc/vulkan/icd.d - - - - /run/opengl-driver/share/vulkan/icd.d/"
  ];
  systemd.settings.Manager.DefaultEnvironment = lib.mkForce "PATH=/run/current-system/sw/bin";

  services.murmur = {
    enable = true;
    openFirewall = true;
  };
  systemd.services.murmur.wantedBy = lib.mkForce [ ];

  # Port for hosting minecraft server
  networking.firewall.allowedTCPPorts = [ 25565 ];
  networking.firewall.allowedUDPPorts = [
    25565
    4445
  ];

  programs.obs-studio = {
    enable = true;
    package = (
      pkgs.obs-studio.override {
        cudaSupport = true;
      }
    );
  };

  programs.wireshark.enable = true;
  programs.wireshark.package = pkgs.wireshark;

  services.ratbagd.enable = true;

  services.tailscale.enable = true;
  systemd.services.tailscaled.wantedBy = lib.mkForce [ ];

  nix = {
    optimise.automatic = true;
    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 5d";
    };
  };

  virtualisation.docker = {
    enable = true;
    enableOnBoot = false;
  };

  virtualisation = {
    waydroid.enable = true;
    waydroid.package = pkgs.waydroid-nftables;
    libvirtd.enable = true;
  };

  programs.virt-manager.enable = true;
}
