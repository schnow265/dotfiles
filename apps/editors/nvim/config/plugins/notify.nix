{
  pkgs,
  ...
}:
{
  vim.lazy.plugins.nvim-notify = {
    package = pkgs.vimPlugins.nvim-notify;
    setupOpts = {
      stages = "slide";
      render = "compact";
    };
  };
}
