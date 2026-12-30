{
  lib,
  ...
}:
let
  inherit (lib.generators) mkLuaInline;
in
{
  vim.filetree.neo-tree = {
    enable = true;
    setupOpts = {
      filesystem = {
        hijack_netrw_behavior = "open_default";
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

  vim.globals = {
    loaded_netrw = 1;
    loaded_netrwPlugin = 1;
  };

  vim.autocmds = [
    {
      event = [ "BufEnter" ];
      desc = "Open neo-tree on the left when entering a directory buffer";
      callback = mkLuaInline /* lua */ ''
        function(args)
          local p = vim.api.nvim_buf_get_name(args.buf)
          if p ~= "" and vim.fn.isdirectory(p) == 1 then
            vim.schedule(function()
              vim.cmd.cd(p)
              vim.cmd("Neotree filesystem left dir=" .. vim.fn.fnameescape(p))
              if vim.api.nvim_buf_is_valid(args.buf) then
                vim.api.nvim_buf_delete(args.buf, { force = true })
              end
            end)
          end
        end
      '';
    }
  ];
}
