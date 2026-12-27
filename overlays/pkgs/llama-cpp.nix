{ inputs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      llama-cpp = prev.llama-cpp.overrideAttrs (old: {
        version = builtins.substring 0 7 inputs._meta.llama-cpp.rev;
        src = inputs.llama-cpp;

        doInstallCheck = false;
      });
    })
  ];
}
