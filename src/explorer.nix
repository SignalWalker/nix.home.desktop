{
  pkgs,
  lib,
  ...
}:
{
  options = {
  };
  disabledModules = [ ];
  imports = lib.listFilePaths ./explorer;
  config = {
    programs.app2unit.enable = true;
    home.packages = [
      # pkgs.resvg # svg preview
      # pkgs.poppler # pdf preview
      pkgs.kdePackages.kdialog # TODO :: why
    ];
  };
  meta = { };
}
