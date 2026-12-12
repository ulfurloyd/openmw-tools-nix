{
  description = "Nix packages for the OpenMW moding ecosystem";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];

      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in {
          gocoverify = pkgs.callPackage ./packages/gocoverify {};
          lumenaire = pkgs.callPackage ./packages/lumenaire {};

          default = self.packages.${system}.gocoverify;
        }
      );
    };
}
