{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  gtk3,
  webkitgtk_4_1,
  sqlite,
}:

rustPlatform.buildRustPackage {
  pname = "wraithguard-toolkit";
  version = "5.0.7";

  src = fetchFromGitHub {
    owner = "staticnation";
    repo = "WraithguardToolkit";
    rev = "a50ba78b7dbf758ff5a9f7df618f537efdd15806";
    hash = "sha256-5sVq0qRS19P2VIkIIQpOW3jjpv1ofIEbI9XwUw31RTQ=";
  };

  sourceRoot = "source/viewer-shell";

  cargoHash = "sha256-XelyFtMmQsTsYCiZHgPGZ+fQCdh+xZ4YFUk+P15rifQ=";

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    gtk3
    webkitgtk_4_1
    sqlite
  ];

  cargoBuildFlags = [
    "--workspace"
    "--bin"
    "wraithguard-toolkit"
    "--bin"
    "wraithguard"
  ];

  postInstall = ''
    docDir="$out/share/doc/wraithguard-toolkit"
    install -d "$docDir"

    for doc in README.md QUICKSTART.md FAQ.md MLOX_RULES.md MERGED_LANDS.md CHANGELOG.md CREDITS.md; do
        install -Dm644 "$src/$doc" "$docDir/$doc"
    done

    install -d "$docDir/License"
    cp -r "$src/License/." "$docDir/License/"
    install -Dm644 "$src/viewer-shell/ui/LICENSE" "$docDir/License/page-GPL-2.0.txt"
    install -Dm644 "$src/viewer-shell/gardenfell/NOTICE" "$docDir/NOTICE"
  '';

  meta = {
    description = "OpenMW modding toolkit with desktop and command-line interfaces";
    homepage = "https://github.com/staticnation/WraithguardToolkit";
    license = with lib.licenses; [ mit gpl2Only bsd3 ofl ];
    mainProgram = "wraithguard-toolkit";
    platforms = [ "x86_64-linux" ];
  };
}
