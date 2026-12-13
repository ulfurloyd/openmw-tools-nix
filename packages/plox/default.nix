{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  openssl,
}:

rustPlatform.buildRustPackage {
  pname = "plox";
  version = "0.5.0";

  src = fetchFromGitHub {
    owner = "rfuzzo";
    repo = "plox";
    rev = "c4a89957b2711e790e4820b5b4ce6b2b5a2a5bce";
    hash = "sha256-iaV6YyBga3QWqryw9Hso5RNzQgQPhV56Wu52SNAkScU=";
  };

  cargoHash = "sha256-2K6Zpz1uUW8QLlWlpsBbMCO9V4O35bKy4xo1t1+INZo=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];

  cargoBuildFlags = [
    "--package"
    "plox"
  ];
  cargoTestFlags = [
    "--package"
    "plox"
  ];

  meta = {
    description = "Plugin Load Order eXpert for Morrowind and OpenMW";
    homepage = "https://github.com/rfuzzo/plox";
    license = lib.licenses.gpl3Only;
    mainProgram = "plox";
    platforms = lib.platforms.linux;
  };
}
