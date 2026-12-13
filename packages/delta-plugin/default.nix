{
  lib,
  rustPlatform,
  fetchFromGitLab,
}:

rustPlatform.buildRustPackage {
  pname = "delta-plugin";
  version = "0.25.3";

  src = fetchFromGitLab {
    owner = "portmod";
    repo = "delta-plugin";
    rev = "a38f7618fbc95842276a06d97e60a82a1b391115";
    hash = "sha256-zi/qObNrQCPr2bE5a4D8QnJs/szTpnWLmvzqRs0GbZc=";
  };

  cargoHash = "sha256-M6yy35Mvr4tW8sDIjyRECLInMJymOEYIdiAG96aDVRI=";

  postInstall = ''
    install -Dm644 LICENSE "$out/share/licenses/delta-plugin/LICENSE"

    install -Dm644 patches/BCoM_WaterWorks.patch.yaml "$out/share/delta-plugin/patches/BCoM_WaterWorks.patch.yaml"
  '';

  meta = {
    description = "Transcoder and merger for Elder Scrolls plugins and OpenMW addons";
    homepage = "https://gitlab.com/portmod/delta-plugin";
    license = lib.licenses.gpl3Plus;
    mainProgram = "delta_plugin";
    platforms = [ "x86_64-linux" ];
  };
}
