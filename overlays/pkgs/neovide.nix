{ inputs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      neovide = prev.neovide.overrideAttrs (old: {
        version = builtins.substring 0 7 inputs._meta.neovide.rev;
        src = inputs.neovide;

        # Vendor from the pinned lockfile instead of reusing nixpkgs' cargoHash.
        cargoDeps = final.rustPlatform.importCargoLock {
          lockFile = "${inputs.neovide}/Cargo.lock";
        };

        doCheck = false;
        doInstallCheck = false;
      });
    })
  ];
}
