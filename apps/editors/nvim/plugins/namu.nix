{
  inputs,
  pkgs,
  ...
}:
{
  programs.nvf.settings.vim.lazy.plugins."namu.nvim" = {
    package = pkgs.vimPlugins.namu-nvim;
    setupModule = "namu";
    setupOpts = {
      namu_symbols.enable = true;
      ui_select.enable = true; # vim.ui.select() wrapper
    };

    cmd = [ "Namu" ];
    keys = [
      {
        mode = "n";
        key = "<leader>ss";
        action = "<cmd>Namu symbols<cr>";
        desc = "Jump to LSP symbol";
      }
      {
        mode = "n";
        key = "<leader>sw";
        action = "<cmd>Namu workspace<cr>";
        desc = "LSP Symbols - Workspace";
      }
    ];
  };
}
