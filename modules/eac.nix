{ pkgs, inputs, ... }:
{
  nixpkgs.overlays = [
    inputs.nix-cachyos-kernel.overlays.pinned
  ];
  boot.loader.systemd-boot.enable = true;
  systemd.package = pkgs.cachyosKernels.systemd-with-signed-bootloader;
  specialisation.eac.configuration = {
    imports = [ ./eac-spec.nix ];
  };
}
