{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    tg-ws-proxy.url = "github:pialtor/tg-ws-proxy-flake";
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, tg-ws-proxy, ... }:
  let
    system = "x86_64-linux";
  in {
    nixosConfigurations.isodin = nixpkgs.lib.nixosSystem {
      inherit system;

      specialArgs = {
        inherit nixpkgs-unstable;

        inherit tg-ws-proxy;
      };

      modules = [
        ./nixos/configuration.nix
      ];
    };
  };
}
