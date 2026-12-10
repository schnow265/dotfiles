{
  inputs,
  pkgs,
  ...
}:
let
  namu = pkgs.vimUtils.buildVimPlugin {
    pname = "namu.nvim"; # must match the attribute name under lazy.plugins
    version = "0.8.0-unstable-2026-11-04";
    src = inputs.namu;
    # The upstream Makefile is for development (formatting, docs, tests)
    dontBuild = true;
    # Only check the entry point; optional modules are loaded on demand
    nvimRequireCheck = "namu";
  };
in
{
  programs.nvf.settings.vim.lazy.plugins."namu.nvim" = {
    package = namu;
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
