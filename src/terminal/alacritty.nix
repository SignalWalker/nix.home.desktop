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
  config = let
      usingNoctalia = false; # config.programs.noctalia.enable;
    in {
    systemd.user.sessionVariables = {
      TERMINAL = "alacritty";
    };

      stylix.targets.alacritty = {
        colors.enable = !usingNoctalia;
    };
    programs.alacritty = {
      enable = true;
      settings = {
        general = {
          import = [] ++ (lib.optionals usingNoctalia ["themes/noctalia.toml"]);
        };
      };
    };
  };
  meta = { };
}
