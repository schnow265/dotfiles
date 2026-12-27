inputs: final: prev: {
  neovide = prev.neovide.overrideAttrs (old: {
    version = builtins.substring 0 7 inputs._meta.neovide.rev;
    src = inputs.neovide;

    doCheck = false;
    doInstallCheck = false;
  });
}
