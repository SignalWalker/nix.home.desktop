{
  config,
  pkgs,
  lib,
  ...
}:
{
  options =
    let
      inherit (lib) mkOption types;
    in
    {
      desktop.compositor.river = {
        rhineSrc = mkOption {
          type = types.path;
        };
      };
    };
  config = {
    assertions = [
      {
        assertion = !config.wayland.windowManager.river.enable;
        message = "the home-manager river module is based on river classic, but we use modern river";
      }
    ];
    xdg.configFile."river/init".source = pkgs.writeShellScript "river-init" ''
      # start window manager
      /home/ash/projects/sys/etoho/target/debug/etoho
    '';
  };
  meta = { };
}
