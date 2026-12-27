{
  inputs,
  ...
}:
{
  imports = [ (inputs.import-tree ./pkgs) ];
}
