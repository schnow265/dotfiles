{
  pkgs,
  ...
}:
{
  programs.nvf.settings.vim.lazy.plugins."barbar.nvim" = {
    package = pkgs.vimPlugins.barbar-nvim;
    setupOpts = {
      stages = "slide";
      render = "compact";
    };
    after = "vim.g.barbar_auto_setup = false";
  };
}
