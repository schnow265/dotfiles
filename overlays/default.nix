{
  inputs,
  ...
}:
{
  nixpkgs.overlays = [
    (import ./mise-bin inputs)
    (import ./neovim inputs)
  ];
}
