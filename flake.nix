{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-kde.url = "github:NixOS/nixpkgs/nixos-25.11";
  };

  outputs = { self, nixpkgs, nixpkgs-kde, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, ... }: {
          nixpkgs.overlays = [
            (final: prev: {
              kdePackages = (import nixpkgs-kde {
                system = pkgs.stdenv.hostPlatform.system;
                config.allowUnfree = true;
              }).kdePackages;
            })
          ];
        })
        ./configuration.nix
      ];
    };
  };
}
