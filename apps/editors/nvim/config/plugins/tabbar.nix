{ pkgs, ... }: {
  vim = {
    # Barbar and nvim-bufferline both draw the tabline, so keep only one enabled
    tabline.nvimBufferline.enable = false;

    # barbar uses nvim-web-devicons for file icons
    visuals.nvim-web-devicons.enable = true;

    extraPlugins.barbar = {
      package = pkgs.vimPlugins.barbar-nvim;
      setup = ''
        -- Must be set before barbar loads, otherwise its auto-setup runs first
        vim.g.barbar_auto_setup = false
        require('barbar').setup {
          animation = true,
          auto_hide = false,
          insert_at_end = true,
        }
      '';
    };

    keymaps = [
      {
        key = "<A-,>";
        mode = "n";
        action = "<Cmd>BufferPrevious<CR>";
        silent = true;
      }
      {
        key = "<A-.>";
        mode = "n";
        action = "<Cmd>BufferNext<CR>";
        silent = true;
      }
      {
        key = "<A-c>";
        mode = "n";
        action = "<Cmd>BufferClose<CR>";
        silent = true;
      }
      {
        key = "<A-p>";
        mode = "n";
        action = "<Cmd>BufferPin<CR>";
        silent = true;
      }
      {
        key = "<C-p>";
        mode = "n";
        action = "<Cmd>BufferPick<CR>";
        silent = true;
      }
    ];
  };
}
