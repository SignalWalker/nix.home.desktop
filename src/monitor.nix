{
  config,
  pkgs,
  lib,
  ...
}:
{
  options = { };
  disabledModules = [ ];
  imports = [ ];
  config = {
    desktop.keybinds.systemMonitorOpen = {
      modifiers = [ "Super" ];
      keysym = "F2";
      description = "open system monitor";
    };
  };
  meta = { };
}
