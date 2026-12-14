{
  lib,
  pkgs,
  src,
}:
pkgs.stdenv.mkDerivation {
  pname = "rhine";
  version = "1.0.0";
  inherit src;
  nativeBuildInputs = [ pkgs.zig ];
}
