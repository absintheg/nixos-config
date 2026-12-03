{
  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      chaotic,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
      util = import ./util.nix { lib = nixpkgs.lib; };

      createSystem =
        name:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit inputs;
            inherit util;
            pkgs-unstable = unstable;
          };
          modules = [
            ({ ... }: {
              networking.hostName = name;
            })
            chaotic.nixosModules.default
            ./overlays.nix
            ./systems/${name}.nix
          ];
        };
    in
    {
      nixosConfigurations = {
        windows = createSystem "windows";
        desktop = createSystem "desktop";
        iso = createSystem "iso";
      };
    };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nixpkgs-kernel.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    nixos-wsl.url = "github:nix-community/NixOS-WSL";
    nixos-wsl.inputs.nixpkgs.follows = "nixpkgs";

    dms-shell.url = "github:duxlabs-dev/dux-shell/stable";
    dms-shell.inputs.nixpkgs.follows = "nixpkgs";

    desktop-config.url = "github:absintheg/desktop-config";
    desktop-config.flake = false;
  };
}
