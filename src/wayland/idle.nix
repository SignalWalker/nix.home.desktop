{
  config,
  pkgs,
  lib,
  ...
}:
let
  wayland = config.desktop.wayland;
  idle = wayland.idle;
  swayidle = config.services.swayidle;
  timeoutModule = lib.types.submoduleWith {
    modules = [
      (
        {
          config,
          lib,
          ...
        }:
        {
          options =
            let
              inherit (lib) mkOption types;
            in
            {
              timeout = mkOption {
                type = types.int;
              };
              command = mkOption {
                type = types.str;
              };
              resume = mkOption {
                type = types.nullOr types.str;
                default = null;
              };
              __toString = mkOption {
                type = types.raw;
                readOnly = true;
                default =
                  self:
                  "${toString self.timeout} ${lib.escapeShellArg self.command}"
                  + (if self.resume != null then " resume ${lib.escapeShellArg self.resume}" else "");
              };
            };
        }
      )
    ];
  };
  swayidleSettingsModule = lib.types.submoduleWith {
    modules = [
      (
        {
          config,
          lib,
          ...
        }:
        {
          options =
            let
              inherit (lib) mkOption types;
              mkEvent =
                args:
                mkOption (
                  {
                    type = types.listOf types.str;
                    default = [ ];
                  }
                  // args
                );
            in
            {
              timeout = mkOption {
                type = types.listOf timeoutModule;
                default = [ ];
              };
              before-sleep = mkEvent { };
              after-resume = mkEvent { };
              lock = mkEvent { };
              unlock = mkEvent { };
              idlehint = mkOption {
                type = types.nullOr types.int;
                default = null;
              };
              __toString = mkOption {
                type = types.raw;
                readOnly = true;
                default =
                  self:
                  let
                    evtsToStr =
                      event:
                      assert builtins.isString event;
                      let
                        entries = self.${event};
                      in
                      assert builtins.isList entries;
                      if event == "timeout" then
                        (builtins.foldl' (acc: tmt: acc + "\ntimeout ${toString tmt}") "" entries)
                      else
                        (builtins.foldl' (
                          acc: cmd:
                          assert builtins.isString cmd;
                          acc + "\n${event} ${lib.escapeShellArg cmd}"
                        ) "" entries);
                  in
                  builtins.foldl' (
                    acc: event:
                    if (event == "idlehint") then
                      acc + (lib.optionalString (self.idlehint != null) "\nidlehint ${toString self.idlehint}")
                    else if event == "__toString" then
                      acc
                    else
                      acc + (evtsToStr event)
                  ) "" (builtins.attrNames self);
              };
            };
        }
      )
    ];
  };
in
{
  options.desktop.wayland.idle =
    let
      inherit (lib) mkOption mkEnableOption types;
    in
    {
      enable = (mkEnableOption "wayland idle daemon") // {
        default = false;
      };
      settings = mkOption {
        type = swayidleSettingsModule;
        default = { };
      };
    };
  imports = [ ];
  config = lib.mkIf idle.enable {
    xdg.configFile."swayidle/config".text = toString idle.settings;
    systemd.user.services."wayland-idle" = {
      Unit = {
        Description = "Idle manager daemon for Wayland.";
        PartOf = [ config.wayland.systemd.target ];
        After = [ config.wayland.systemd.target ];
      };
      Service = {
        Environment = [ "PATH=/run/current-system/sw/bin:/etc/profiles/per-user/%u/bin" ];
        ExecStart = "${swayidle.package}/bin/swayidle -w";
        Slice = "service-graphical.slice";
      };
      Install = {
        WantedBy = [ config.wayland.systemd.target ];
      };
    };

    desktop.wayland.idle.settings =
      let
        lock = "swaylock -f --effect-scale 0.5 --effect-blur 5x3";
        outputOn = "swaymsg \"output * dpms on\"";
        outputOff = "swaymsg \"output * dpms off\"";
        sleep = "systemctl sleep";
      in
      {
        before-sleep = [
          "playerctl pause"
          lock
        ];
        lock = [ lock ];
        timeout = [
          {
            timeout = 60;
            command = "if pgrep -x swaylock; then ${outputOff}; fi";
            resume = outputOn;
          }
          {
            timeout = 900;
            command = outputOff;
            resume = outputOn;
          }
          {
            timeout = 1800;
            command = sleep;
          }
        ];
      };
  };
}
