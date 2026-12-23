{
  inputs,
  ...
}:
{
  nixpkgs.overlays = [ (import ./mise-bin inputs) ];
}
