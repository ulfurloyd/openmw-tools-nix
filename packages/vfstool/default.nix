{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage rec {
  pname = "vfstool";
  version = "1.0.1";

  src = fetchFromGitHub {
    owner = "DreamWeave-MP";
    repo = "vfstool";
    rev = "95f540233de85051ee06cd47025987d3367ad327";
    hash = "sha256-gJ1SIVoykz8Ho/R/Rl4OmBGsC33U7CV2aP+GKH7Oxm4=";
  };

  cargoLock.lockFile = "${src}/Cargo.lock";

  cargoBuildFlags = [
    "--package"
    "vfstool"
  ];

  cargoTestFlags = [
    "--workspace"
  ];

  postPatch = ''
    rm -f .cargo/config.toml
  '';

  meta = {
    description = "Command-line tool for inspecting and manipulating OpenMW virtual file systems";
    homepage = "https://github.com/DreamWeave-MP/vfstool";
    license = with lib.licenses; [
      mit
      asl20
    ];
    mainProgram = "vfstool";
    platforms = lib.platforms.linux;
  };
}
