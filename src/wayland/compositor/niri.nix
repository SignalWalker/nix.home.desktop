{
  osConfig,
  config,
  pkgs,
  lib,
  ...
}:
let
  niri = config.wayland.windowManager.niri;
in
{
  options = { };
  disabledModules = [ ];
  imports = [ ];
  config = {
    # wayland.windowManager.niri = {
    #   enable = true;
    #   package = if osConfig.programs.niri.enable or false then null else pkgs.niri;
    #   systemd.enable = false; # managed by UWSM
    # };
  };
  meta = { };
}
