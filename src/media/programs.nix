{
  pkgs,
  lib,
  ...
}:
{
  imports = lib.listFilePaths ./programs;
  config = {
    home.packages = [
      # archives
      (pkgs.ouch.override {
        enableUnfree = true; # rar support
      })
      pkgs.p7zip-rar
      pkgs.unzip
      pkgs.unrar
      pkgs.unar
    ];
  };
}
