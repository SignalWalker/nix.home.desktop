{
  config,
  pkgs,
  lib,
  ...
}:
{
  options =
    let
      inherit (lib) mkOption mkEnableOption types;
      workspaceType = types.submoduleWith {
        modules = [
          (
            {
              config,
              lib,
              name,
              ...
            }:
            {
              options =
                let
                  inherit (lib) mkOption mkEnableOption types;
                in
                {
                  name = mkOption {
                    type = types.str;
                    default = name;
                  };
                  persistent = mkOption {
                    type = types.bool;
                    default = false;
                    description = "Whether the workspace should persist even when empty. If not, it is deleted when empty and created when a window is sent to it.";
                  };
                  order = mkOption {
                    type = types.nullOr types.int;
                    default = null;
                    description = "The ordering of this workspace in lists. If null, it will be ordered by creation.";
                  };
                };
              config = { };
            }
          )
        ];
      };
    in
    {
      desktop.workspaces = {
        workspaces = mkOption {
          type = types.attrsOf workspaceType;
          default = { };
        };
      };
    };
  config = {

  };
}
