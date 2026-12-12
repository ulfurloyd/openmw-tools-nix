{ self }:
{ lib, pkgs, ... }:
let
  umo = self.packages.${pkgs.stdenv.hostPlatform.system}.umo;
in
{
  home.packages = [ umo ];

  xdg.desktopEntries.umo = {
    name = "umo NXM/MOMW Scheme Handler";
    exec = "umo %u";
    terminal = false;
    startupNotify = false;
    noDisplay = true;
    mimeType = [
      "x-scheme-handler/nxm"
      "x-scheme-handler/momw"
    ];
  };

  xdg.mimeApps = {
    enable = lib.mkDefault true;

    associations.added = {
      "x-scheme-handler/nxm" = [ "umo.desktop" ];
      "x-scheme-handler/momw" = [ "umo.desktop" ];
    };

    defaultApplications = {
      "x-scheme-handler/momw" = [ "umo.desktop" ];
    };
  };
}
