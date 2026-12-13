{
  lib,
  buildGoModule,
  fetchFromGitLab,
}:

buildGoModule {
  pname = "momw-configurator";
  version = "1.28";

  src = fetchFromGitLab {
    owner = "modding-openmw";
    repo = "momw-configurator";
    rev = "aa325d54376b91c53d315c25ad280aeefbdafe9b";
    hash = "sha256-EhBokscyi+WFZT413crXXyCJD/o930lyh6SnOBinJZo=";
  };

  vendorHash = "sha256-8jEMUnLQ4AVLjPqZeWYVsUBw37J4pQx7vuOstrKo55o=";

  subPackages = [ "cmd/momw-configurator" ];

  buildFlags = [ "-buildmode=pie" ];

  ldflags = [
    "-linkmode=external"
    "-s"
    "-w"
    "-X=gitlab.com/modding-openmw/momw-configurator/cfg.Version=1.28"
  ];

  checkPhase = ''
    runHook preCheck
    go test ./...
    runHook postCheck
  '';

  postInstall = ''
    install -Dm644 LICENSE "$out/share/licenses/momw-configurator/LICENSE"
  '';

  meta = {
    description = "Configurator for Morrowind modlists from Modding OpenMW";
    homepage = "https://gitlab.com/modding-openmw/momw-configurator";
    license = lib.licenses.mit;
    mainProgram = "momw-configurator";
    platforms = [ "x86_64-linux" ];
  };
}
