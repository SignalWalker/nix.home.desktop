{
  config,
  pkgs,
  lib,
  ...
}:

{
  config =
    let
      scripts = builtins.listToAttrs (
        map (
          script:
          let
            name = baseNameOf script;
          in
          {
            name = builtins.unsafeDiscardStringContext name;
            value = script;
          }
        ) (lib.listFilePaths ./scripts)
      );
    in
    {
      xdg.binFile = builtins.mapAttrs (name: source: {
        executable = true;
        inherit source;
      }) scripts;
    };
}
