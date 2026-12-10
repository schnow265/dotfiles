{
  pkgs,
  ...
}:
{
  programs.nvf.settings.vim = {
    lsp = {
      enable = true;
      trouble = {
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
    };

    visuals.fidget-nvim = {
      enable = true;
    };

    treesitter = {
      enable = true;
      autotagHtml = true;
      context.enable = true;
      grammars = pkgs.vimPlugins.nvim-treesitter.allGrammars;
    };
  };
}
