{
  pkgs,
  inputs,
  lib,
  ...
}:
let
  # This part was written by AI
  # The pinned nixpkgs used for NixOS modules still appends
  # nixos/modules/system/boot/systemd-search-path.patch to systemd.package.
  # The CachyOS systemd already contains the identical change as
  # 0003-add-rootprefix-to-lookup-dir-paths.patch, so the second application
  # fails with "Reversed (or previously applied) patch detected".
  # Drop the duplicate here; the NixOS module re-adds the same change.
  cachyosSystemd = pkgs.cachyosKernels.systemd-with-signed-bootloader.overrideAttrs (old: {
    patches = builtins.filter (p: !(lib.hasInfix "add-rootprefix-to-lookup-dir-paths" (toString p))) (
      old.patches or [ ]
    );
  });
in
{
  nixpkgs.overlays = [
    inputs.nix-cachyos-kernel.overlays.pinned
  ];
  boot.loader.systemd-boot.enable = true;
  systemd.package = cachyosSystemd;
  specialisation.eac.configuration = {
    imports = [ ./eac-spec.nix ];
  };
}
