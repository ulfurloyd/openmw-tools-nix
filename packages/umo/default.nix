{
  lib,
  python3Packages,
  fetchFromGitHub,
  fetchFromGitLab,
  fetchPypi,
  makeWrapper,
  curldl,
  tes3cmd,
  _7zz-rar,
  xdg-utils,
}:
let
  click = python3Packages.click.overridePythonAttrs (_: rec {
    version = "8.1.8";

    src = fetchFromGitHub {
      owner = "pallets";
      repo = "click";
      tag = version;
      hash = "sha256-pAAqf8jZbDfVZUoltwIFpov/1ys6HSYMyw3WV2qcE/M=";
    };
  });

  pycurl = python3Packages.pycurl.overridePythonAttrs (_: rec {
    version = "7.49.0";

    src = fetchPypi {
      inherit version;
      pname = "pycurl";
      hash = "sha256-1DJ9qd6nJ2j5Qvgxu6paZK3KTXyJ8xQdp6gz08YAq5A=";
    };

    patches = [ ];
  });

  curldlForUmo = curldl.overridePythonAttrs (_: {
    dependencies = with python3Packages; [
      pycurl
      tenacity
      tqdm
    ];
  });
in
python3Packages.buildPythonApplication rec {
  pname = "umo";
  version = "0.11.5";

  pyproject = true;

  src = fetchFromGitLab {
    owner = "modding-openmw";
    repo = "umo";
    rev = version;
    hash = "sha256-QKQpvqk67JmO0s7jBaU6yOdigkItm5zm9Z+9Ww4MbWE=";
  };

  build-system = with python3Packages; [
    setuptools
    setuptools-scm
  ];

  dependencies = with python3Packages; [
    beautifulsoup4
    coloredlogs
    click
    curldlForUmo
    dbus-python
    platformdirs
    plyer
    pwinput
    pycryptodomex
    pycurl
    pydantic
    questionary
    rich
    tenacity
    toml
    tqdm
    typer
    wand
    websockets
    xsdata
  ];

  nativeBuildInputs = [ makeWrapper ];

  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [
      tes3cmd
      _7zz-rar
      xdg-utils
    ])
  ];

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail \
        '[tool.setuptools]' \
        '[tool.setuptools]
    py-modules = [
      "args", "cache", "checks", "config", "dl", "endorse",
      "handlers", "hash", "helper", "icon", "link_socket",
      "log", "mega", "momw_types", "nexus_limits", "nexus",
      "nodeps", "notification", "package_format", "p",
      "pseudomagic", "rar", "single_file_archive", "sso",
      "subcmds", "u7zip", "umocurldl", "umodb", "umonxm",
      "umo", "umorequests", "umotqdmrich", "wayback"
    ]'
  '';

  meta = {
    description = "Automatic modlist downloader for Modding-OpenMW.com";
    homepage = "https://gitlab.com/modding-openmw/umo";
    license = lib.licenses.agpl3Only;
    mainProgram = "umo";
    platforms = lib.platforms.linux;
  };
}
