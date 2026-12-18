{
  pkgs,
  ...
}:
{
  programs.nvf.settings.vim = {
    treesitter = {
      enable = true;
      autotagHtml = true;
      context.enable = true;
      grammars = pkgs.vimPlugins.nvim-treesitter.allGrammars;
    };
  };
}
