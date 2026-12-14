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
  config = {
    home.packages = [
      ((pkgs.emacsPackagesFor pkgs.emacs-pgtk).emacsWithPackages (epkgs: [
        # epkgs.tree-sitter-langs
        # epkgs.treesit-grammars."with-all-grammars"
      ]))
      # packages recommended by https://github.com/doomemacs/core/blob/master/docs/getting_started.org#nixos
      pkgs.clang
    ];
  };
  meta = { };
}
