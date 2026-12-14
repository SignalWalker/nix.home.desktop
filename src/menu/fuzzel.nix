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
  config =
    let
      fuzzel = config.programs.fuzzel;
    in
    {
      assertions = [
        {
          assertion = fuzzel.enable -> config.programs.app2unit.enable;
          message = "fuzzel is configured such that it requires app2unit to be enabled";
        }
      ];
      # fuzzel has an anti-ai policy
      programs.fuzzel = {
        enable = true;
        settings = {
          main = {
            terminal = "app2unit -T -- '{cmd}'";
            launch-prefix = "app2unit --";
            keyboard-focus = "on-demand";
            exit-on-keyboard-focus-loss = true;
            # theme
            use-bold = true;
            gamma-correct-blending = true;
            tabs = 4;
            scaling-filter = "nearest";
          };
        };
      };
      desktop.keybinds = {
        launcherRun = {
          umbriel = {
            enable = true;
            action = "spawn";
            args = [ "fuzzel" ];
          };
        };
      };
    };
  meta = { };
}
