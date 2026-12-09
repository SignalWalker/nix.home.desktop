{
  pkgs,
  ...
}:
{
  config = {

    programs.obs-studio = {
      enable = true;
      plugins = (
        builtins.attrValues {
          inherit (pkgs.obs-studio-plugins)
            wlrobs
            obs-pipewire-audio-capture
            obs-vkcapture
            ;
        }
      );
    };
  };
  meta = { };
}
