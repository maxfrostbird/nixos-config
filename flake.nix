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
        ({ system, ... }: {
          nixpkgs.overlays = [
            (final: prev: {
              kdePackages = (import nixpkgs-kde {
                inherit system;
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
