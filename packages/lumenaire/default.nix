{
  lib,
  buildGoModule,
  fetchFromGitLab,
}:

let
  version = "1.0-test";
in
buildGoModule {
  pname = "lumenaire";
  inherit version;

  src = fetchFromGitLab {
    owner = "modding-openmw";
    repo = "lumenaire";
    rev = "b8f490016195472d8735086c88e123f0a6fceca3";
    hash = "sha256-45bvdfEBzHlJ03prLt2weyHIXosRF3oW3iW480aRYEQ=";
  };

  vendorHash = "sha256-PtwksMRqo9G9F4b73L4+SpX9b1C3vqvA3MfWt9pxpeM=";

  env.CGO_ENABLED = "0";

  ldflags = [
    "-s"
    "-w"
    "-X"
    "main.version=${version}"
  ];

  subPackages = [ "." ];

  postInstall = ''
    install -Dm644 LICENSE $out/share/licenses/lumenaire/LICENSE
    install -Dm644 NOTICE.md $out/share/doc/lumenaire/NOTICE.md
    install -d $out/share/licenses/lumenaire

    cp -r licenses/. $out/share/licenses/lumenaire/
  '';

  meta = {
    description = "OpenMW lighting fixes and Enlightened Flames utility";
    homepage = "https://modding-openmw.gitlab.io/lumenaire/";
    license = lib.licenses.gpl3Plus;
    mainProgram = "lumenaire";
    platforms = lib.platforms.linux;
  };
}
