{
  lib,
  ...
}:
{
  # include non-free packages here.
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "obsidian"
      "barbar.nvim"
    ];
}
