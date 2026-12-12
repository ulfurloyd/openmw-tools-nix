{
  description = "Nix packages for the OpenMW modding ecosystem";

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
          openmw-validator = pkgs.callPackage ./packages/openmw-validator {};
          wraithguard-toolkit = pkgs.callPackage ./packages/wraithguard-toolkit {};

          default = self.packages.${system}.gocoverify;
        }
      );

      checks = forAllSystems (system: {
        openmw-validator = self.packages.${system}.openmw-validator;
      });
    };
}
