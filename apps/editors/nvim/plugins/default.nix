{ lib, ... }:
let
  dir = ./.;
  files = lib.filterAttrs
    (name: type:
      type == "regular"
      && lib.hasSuffix ".nix" name
      && name != "default.nix")
    (builtins.readDir dir);
in
{
  imports = lib.mapAttrsToList (name: _: dir + "/${name}") files;
}
