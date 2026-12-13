{
  lib,
  stdenv,
  fetchFromGitLab,
  perl,
  python3,
}:

stdenv.mkDerivation {
  pname = "tes3cmd";
  version = "0.40-pre-release-2";

  src = fetchFromGitLab {
    owner = "modding-openmw";
    repo = "tes3cmd-build";
    rev = "98d13350460eb836f3a44595b218549263835f64";
    hash = "sha256-siGDHTpJFICJVoycHpXr7egkss7lwZXrd2KKboohSbk=";
  };

  nativeBuildInputs = [
    perl
    python3
  ];

  dontBuild = true;

  doCheck = true;

  checkPhase = ''
    runHook preCheck
    perl -c tes3cmd
    python3 tests/test_regressions.py
    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 tes3cmd "$out/bin/tes3cmd"
    install -Dm644 LICENSE "$out/share/licenses/tes3cmd/LICENSE"
    runHook postInstall
  '';

  postPatch = ''
    substituteInPlace tes3cmd \
      --replace-fail '#!/usr/bin/perl' '#!${perl}/bin/perl'
  '';

  meta = {
    description = "Command-line tool for inspecting and modifying Morrowind plugins";
    homepage = "https://gitlab.com/modding-openmw/tes3cmd-build";
    license = lib.licenses.mit;
    mainProgram = "tes3cmd";
    platforms = lib.platforms.linux;
  };
}
