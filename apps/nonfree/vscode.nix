{
  pkgs,
  ...
}:
{
  programs.vscode = {
    enable = true;
  };

  imports = [
    ./nonfree.nix
  ];
}
