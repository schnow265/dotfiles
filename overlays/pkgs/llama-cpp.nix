{ inputs, lib, ... }:
let
  cmakeFeature = lib.cmakeFeature;

  version = builtins.substring 0 7 inputs._meta.llama-cpp.rev;
in
{
  nixpkgs.overlays = [
    (final: prev: {
      llama-cpp = prev.llama-cpp.overrideAttrs (old: {
        version = version;
        src = inputs.llama-cpp;

        doInstallCheck = false;
        cmakeFlags = old.cmakeFlags or [] ++ [
          (cmakeFeature "LLAMA_BUILD_COMMIT" version)
        ];
      });
    })
  ];
}
