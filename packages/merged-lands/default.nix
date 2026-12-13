{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage {
  pname = "merged-lands";
  version = "1.4";

  src = fetchFromGitHub {
    owner = "Sophialovesmorrowind";
    repo = "OpenMWMergedLands";
    rev = "1.4";
    hash = "sha256-Ha6O38WWWKT7hPkPj2EEWkA9edU7Nsn5Q6p2m2dntc8=";
  };

  cargoHash = "sha256-eUrRZog58dHwXz/UHJJyNpbSG1p/ZBN2ONiTzqofCdU=";

  postInstall = ''
    install -Dm644 LICENSE \
      "$out/share/licenses/merged-lands/LICENSE"
  '';

  meta = {
    description = "Merge landscape changes from Morrowind plugins";
    homepage = "https://github.com/Sophialovesmorrowind/OpenMWMergedLands";
    license = lib.licenses.mit;
    mainProgram = "merged_lands";
    platforms = lib.platforms.linux;
  };
}
