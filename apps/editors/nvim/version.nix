{
  pkgs,
  inputs,
  lib,
  ...
}:
let
  neovim = pkgs.neovim-unwrapped.overrideAttrs (old: {
    version = builtins.substring 0 7 inputs._meta.neovim.rev;
    src = inputs.neovim;

    # we don't need to run these checks as they don't properly work.
    doCheck = false;
    doInstallCheck = false;

    buildInputs = old.buildInputs ++ [ pkgs.libghostty-vt ];
    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.libghostty-vt ];
    cmakeFlags = old.cmakeFlags ++ [ ];
  });
in
{
  programs.nvf.settings = {
    mnw.neovim = lib.mkForce neovim;
    vim.package = neovim;
  };
}
