{
  osConfig,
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
      toml = pkgs.formats.toml { };
    in
    {
      xdg.configFile."umbriel/keybinds.toml".source = toml.generate "umbriel-keybinds.toml" {
        keybinds = (
          lib.mapAttrs' (name: kb: {
            name = kb.umbriel.keyStr;
            value = kb.umbriel.bindToml;
          }) (lib.filterAttrs (name: val: val.umbriel.enable) config.desktop.keybinds)
        );
      };
      programs.umbriel = {
        enable = true;
        settings = {
          include = {
            files = [
              "keybinds.toml"
            ]
            ++ (map (path: "${config.programs.umbriel.package}/share/umbriel/effects/${path}/effect.toml") [
            ]);
            optional.files = [
              "testing.toml"
              "noctalia.toml"
            ];
          };
          workspaces = {
            back_and_forth = true;
          };
          scratchpad = [
            {
              name = "terminal";
              spawn_when_empty = "alacritty --class scratch_term";
              proportional_size = true;
            }
          ];
          window_rule = [
            {
              match = {
                "app_id" = "scratch_term";
              };
              default_scratchpad = "terminal";
              default_floating_size = {
                width = 0.83;
                height = 0.83;
              };
            }
            {
              match = {
                "is_floating" = true;
              };
              title_bar = "on";
            }
            {
              match = {
                "is_dialog" = true;
              };
              title_bar_buttons = [ "close" ];
            }
            {
              match = {
                "app_id" = "game.exe";
              };
              default_floating = true;
              title_bar = "off";
            }
          ];
          keybinds = {
            "Super+Shift+Grave" = {
              action = "window-move-to-scratchpad terminal";
            };
            "Super+Grave" = {
              action = "scratchpad-toggle terminal";
            };
          };
          input = {
            touchpad = {
              natural_scroll = true;
            };
          };
          output = {
            # tv
            "BBY 32DR310NA17 0x01010101" = {
              tearing = true;
              enabled = false;
              position = [
                (-2566)
                0
              ];
            };
            # horizontal
            "Dell Inc. DELL U2415 CFV9N73Q0HAS" = {
              tearing = true;
              color_profile = "edid";
              position = [
                0
                0
              ];
              focus_at_startup = true;

              layout = {
                mode = "scrolling";
                scrolling = {
                  default_extent_fraction = 0.5;
                };
              };
            };
            # vertical
            "Dell Inc. DELL U2415 CFV9N7AJ21LS" = {
              tearing = true;
              color_profile = "edid";
              position = [
                (-1200)
                (-390)
              ];
              transform = "270";
              workspace_axis = "horizontal";
              layout = {
                mode = "scrolling";
                scrolling = {
                  default_extent_fraction = 0.5;
                };
              };
            };
          };
          animation = {
            enabled = false;
          };
          appearance = {
            corner_radius = 0;
            opaque_fullscreen = false;
          };
        };
      };
    };
  meta = { };
}
