# Configuration copied from:
# https://github.com/chaotic-cx/nyx/blob/main/modules/nixos/cachyos-eac.nix

{
  pkgs,
  lib,
  ...
}:
let
  serviceName = "easyanticheat_eos";
  serviceBinary = "/usr/local/bin/${serviceName}";
  serviceLibraries = [
    pkgs.systemd
    pkgs.stdenv.cc.cc.lib
  ];
in
{
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-eac;
  boot.kernelParams = lib.mkAfter [
    "lockdown=integrity"
    "module.sig_enforce=1"
    "intel_iommu=on"
    "iommu.passthrough=0"
    "sysctl.kernel.kexec_load_disabled=1"
  ];
  security.lsm = lib.mkForce [
    "landlock"
    "lockdown"
    "yama"
    "integrity"
    "bpf"
  ];

  boot.kexec.enable = lib.mkForce false;
  boot.kernelPatches = lib.mkForce [ ];
  # boot.extraModulePackages = lib.mkForce [ ];

  # Service configuration

  security.polkit = {
    enable = true;
    enablePkexecWrapper = true;
  };
  programs.nix-ld = {
    enable = true;
    libraries = serviceLibraries;
  };
  # The installer writes its binary and vendor units to these directories.
  systemd.tmpfiles.rules = [
    "d /usr/local/bin 0755 root root -"
    "d /usr/lib/systemd/system/sockets.target.d 0755 root root -"
  ];

  systemd.sockets.${serviceName} = {
    wantedBy = [ "sockets.target" ];
    socketConfig.ListenSequentialPacket = "@${serviceName}";
  };

  systemd.services.${serviceName} = {
    description = "Easy Anti-Cheat (Epic Online Services)";
    requires = [ "${serviceName}.socket" ];
    startLimitIntervalSec = 10;
    startLimitBurst = 20;
    unitConfig.ConditionPathExists = serviceBinary;
    environment = {
      EAC_MODE_SERVICE = "1";
      NIX_LD = pkgs.stdenv.cc.bintools.dynamicLinker;
      NIX_LD_LIBRARY_PATH = lib.makeLibraryPath serviceLibraries;
    };
    serviceConfig = {
      ExecStart = serviceBinary;
      Type = "notify";
      NonBlocking = true;
      TimeoutStartSec = 10;
    };
  };
}
