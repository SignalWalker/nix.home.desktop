{
  config,
  lib,
  ...
}:
{
  config = {
    desktop.keybinds = {
      clipboardHistoryShow = {
        modifiers = [ "Super" ];
        keysym = "V";
        description = "show clipboard history";
      };
    };
  };
}
