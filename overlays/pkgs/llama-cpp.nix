{ lib, ... }:
let
  cmakeBool = lib.cmakeBool;
in
{
  nixpkgs.overlays = [
    (final: prev: {
      llama-cpp = prev.llama-cpp.overrideAttrs (old: {
        cmakeFlags = old.cmakeFlags or [] ++ [
          (cmakeBool "GGML_NATIVE" true) # sacrafice deterministic for speed.
        ];
      });
    })
  ];
}
