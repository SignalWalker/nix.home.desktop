{
  config,
  pkgs,
  lib,
  ...
}:
{
  options =
    let
      inherit (lib) types mkEnableOption mkOption;
    in
    { };
  disabledModules = [ ];
  imports = [ ];
  config = {
    warnings = [ "warning" ];
    assertions = [
      {
        assertion = false;
        message = "assertion";
      }
    ];
  };
  meta = { };
}
