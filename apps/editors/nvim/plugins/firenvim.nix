{
  pkgs,
  ...
}:
{
  programs.nvf.settings.vim = {
    startPlugins = with pkgs.vimPlugins; [
      firenvim
    ];
  };
}
