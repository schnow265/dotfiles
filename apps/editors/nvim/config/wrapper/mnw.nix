{
  pkgs,
  ...
}:
{
  mnw = {
    enable = true;
    extraBinPath = with pkgs; [
      ripgrep
      fzf
    ];
    aliases = [
      "vi"
      "vim"
    ];
  };

  vim = {
    viAlias = false;
    vimAlias = false;
  };
}
