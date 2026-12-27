{
  inputs,
  ...
}:
{
  nixpkgs.overlays = [
    (import ./pkgs/mise-bin inputs)
    (import ./pkgs/neovim.nix inputs)
    (import ./pkgs/neovide.nix inputs)
    (import ./pkgs/topgrade.nix inputs)
  ];
}
