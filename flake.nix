{
  description = "Nix packages for the OpenMW modding ecosystem";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  outputs =
    { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];

      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfreePredicate =
              pkg:
              builtins.elem (nixpkgs.lib.getName pkg) [
                "7zz"
                "uasm"
              ];
          };
        in
        {
          gocoverify = pkgs.callPackage ./packages/gocoverify { };
          lumenaire = pkgs.callPackage ./packages/lumenaire { };
          openmw-validator = pkgs.callPackage ./packages/openmw-validator { };
          wraithguard-toolkit = pkgs.callPackage ./packages/wraithguard-toolkit { };
          curldl = pkgs.callPackage ./packages/curldl { };
          momw-configurator = pkgs.callPackage ./packages/momw-configurator { };
          delta-plugin = pkgs.callPackage ./packages/delta-plugin { };
          merged-lands = pkgs.callPackage ./packages/merged-lands { };
          tes3cmd = pkgs.callPackage ./packages/tes3cmd { };
          plox = pkgs.callPackage ./packages/plox { };
          vfstool = pkgs.callPackage ./packages/vfstool { };
          umo = pkgs.callPackage ./packages/umo {
            inherit (self.packages.${system}) curldl;
          };
        }
      );

      checks = forAllSystems (system: {
        inherit (self.packages.${system})
          gocoverify
          lumenaire
          openmw-validator
          wraithguard-toolkit
          curldl
          umo
          momw-configurator
          delta-plugin
          merged-lands
          tes3cmd
          plox
          vfstool
          ;
      });

      homeModules = {
        umo = import ./modules/umo.nix {
          inherit self;
        };
      };

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);
    };
}
