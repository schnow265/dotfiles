{
  ...
}:
{
  programs.nvf.settings.vim.lsp.trouble = {
    enable = true;
    mappings = {
      documentDiagnostics = "<leader>xX";
      locList = "<leader>xl";
      lspReferences = "<leader>cl";
      quickfix = "<leader>xq";
      symbols = "<leader>xs";
      workspaceDiagnostics = "<leader>lwd";
    };
  };
}
