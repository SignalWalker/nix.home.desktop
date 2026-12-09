{
  lib,
  ...
}:
{
  imports = lib.listFilePaths ./menu;
  config = {
    desktop.keybinds = {
      launcherRun = {
        modifiers = [ "Super" ];
        keysym = "D";
        description = "open application launcher";
        umbriel = {
          enable = true;
        };
      };
      launcherRunAlt = {
        modifiers = [
          "Super"
          "ALT"
        ];
        keysym = "D";
        description = "open application launcher (alt)";
        umbriel = {
          enable = true;
        };
      };
    };
  };
  meta = { };
}
