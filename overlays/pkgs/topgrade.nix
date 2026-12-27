{inputs, ...}: {
  nixpkgs.overlays = [
    (final: prev: {
      topgrade = prev.topgrade.overrideAttrs (old: {
        version = builtins.substring 0 7 inputs._meta.topgrade.rev;
        src = inputs.topgrade;

        # Vendor from the pinned lockfile instead of reusing nixpkgs' cargoHash.
        cargoDeps = final.rustPlatform.importCargoLock {
          lockFile = "${inputs.topgrade}/Cargo.lock";
        };

        doCheck = false;
        doInstallCheck = false;
      });
    })
  ];
}
