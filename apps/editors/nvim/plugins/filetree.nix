{
  ...
}:
{
  programs.nvf.settings.vim.filetree.neo-tree = {
    enable = true;
    setupOpts = {
      filesystem = {
        filtered_items = {
          visible = true;
        };
        window = {
          mappings = {
            "\\" = "close_window";
          };
        };
      };
    };
  };
}
