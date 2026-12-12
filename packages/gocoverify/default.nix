{
  lib,
  buildGoModule,
  fetchFromGitLab,
}:

buildGoModule {
  pname = "gocoverify";
  version = "1.1";

  src = fetchFromGitLab {
    owner = "modding-openmw";
    repo = "gocoverify";
    rev = "16bfb4d727aa32a0f2021c66bc5e034cf813f58e";
    hash = "sha256-kJU22EjGPur9psM5QyKvsYtCHcqIS5I3lNHed3r3fVk=";
  };

  vendorHash = "sha256-PtwksMRqo9G9F4b73L4+SpX9b1C3vqvA3MfWt9pxpeM=";

  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-w"
  ];

  meta = {
    description = "Groundcover generator for OpenMW";
    homepage = "https://modding-openmw.gitlab.io/gocoverify/";
    license = lib.licenses.gpl3Plus;
    mainProgram = "gocoverify";
    platforms = [ "x86_64-linux" ];
  };
}
