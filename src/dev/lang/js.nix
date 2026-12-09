{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.signal.dev.lang.js;
in
{
  imports = [ ];
  config = {
    systemd.user.sessionVariables.npm_config_prefix = "${config.home.homeDirectory}/.local/npm";
    home.sessionPath = [ "${config.systemd.user.sessionVariables.npm_config_prefix}/bin" ];
  };
}
