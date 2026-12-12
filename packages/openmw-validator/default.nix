{
  lib,
  buildGoModule,
  fetchFromGitLab,
}:

buildGoModule {
  pname = "openmw-validator";
  version = "1.16";

  src = fetchFromGitLab {
    owner = "modding-openmw";
    repo = "openmw-validator";
    rev = "49bc2a09f65f18a742a61700fac2d88ccd6d867f";
    hash = "sha256-av5Sy451PvbfIZ9Mo6AJcd+T7MULinq9kteVs4n+FPg=";
  };

  vendorHash = "sha256-x4n07zJj8M8mraMNMbtGwe/EBzzGVTcK7mrfi9KFips=";

  subPackages = [ "cmd/openmw-validator" ];

  ldflags = [
    "-s"
    "-w"
    "-X"
    "git.sr.ht/~hristoast/openmw-validator/config.Version=1.16"
  ];

  postInstall = ''
    install -Dm644 LICENSE \
      $out/share/licenses/openmw-validator/LICENSE
  '';

  meta = {
    description = "Validator for OpenMW configuration and mod load orders";
    homepage = "https://modding-openmw.gitlab.io/openmw-validator/";
    license = lib.licenses.gpl3Only;
    mainProgram = "openmw-validator";
    platforms = lib.platforms.linux;
  };
}
