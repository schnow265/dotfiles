{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    obsidian
  ];

  imports = [
    ./nonfree.nix
  ];
}
