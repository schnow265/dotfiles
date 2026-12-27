{ inputs, ... }: {
  nixpkgs.overlays = [
    (final: prev: {
      neovim-unwrapped = prev.neovim-unwrapped.overrideAttrs (old: {
        version = builtins.substring 0 7 inputs._meta.neovim.rev;
        src = inputs.neovim;

        # we don't need to run these checks as they don't properly work.
        doCheck = false;
        doInstallCheck = false;

        buildInputs = old.buildInputs ++ [ final.libghostty-vt ];
        nativeBuildInputs = old.nativeBuildInputs ++ [ final.libghostty-vt ];
      });
    })
  ];
}
