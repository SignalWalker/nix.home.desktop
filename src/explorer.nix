{
  config,
  pkgs,
  lib,
  ...
}:
{
  options = {
  };
  disabledModules = [ ];
  config = {
    assertions = [
      {
        assertion = config.programs.app2unit.enable;
        message = "for some reason, i had an app2unit.enable in explorer.nix";
      }
    ];
    home.packages = [
      # pkgs.resvg # svg preview
      # pkgs.poppler # pdf preview
      pkgs.kdePackages.kdialog # TODO :: why
    ];
  };
  meta = { };
}
