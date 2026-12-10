{
  pkgs,
  ...
}:
{
  programs.nvf.settings.vim.lazy.plugins.nvim-notify = {
    package = pkgs.vimPlugins.nvim-notify;
    setupOpts = {
      stages = "slide";
      render = "compact";
    };
  };
}
