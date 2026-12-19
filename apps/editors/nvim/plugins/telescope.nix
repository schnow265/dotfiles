{
  pkgs,
  lib,
  ...
}:
let
  inherit (lib.generators) mkLuaInline;

  # Extra mappings that nvf has no dedicated option for
  bind = key: desc: lua: {
    mode = "n";
    inherit key desc;
    lua = true;
    action = "function() ${lua} end";
  };
in
{
  vim = {
    telescope = {
      enable = true;
      extensions = [
        {
          name = "fzf";
          packages = [ pkgs.vimPlugins.telescope-fzf-native-nvim ];
        }
        {
          name = "ui-select";
          packages = [
            (pkgs.vimPlugins.telescope-ui-select-nvim.overrideAttrs (old: {
              postPatch = (old.postPatch or "") + ''
                substituteInPlace lua/telescope/_extensions/ui-select.lua \
                  --replace-fail "vim.F.if_nil" "vim.nonnil"
              '';
            }))
          ];
        }
      ];
      setupOpts = {
        extensions = {
          ui-select = [ (mkLuaInline "require('telescope.themes').get_dropdown()") ];
          projects = {
            prompt_prefix = "󱎸  ";
            layout_strategy = "horizontal";
            layout_config = {
              anchor = "N";
              height = 0.25;
              width = 0.6;
              prompt_position = "bottom";
            };
          };
        };
      };
      mappings = {
        helpTags = "<leader>sh";
        findFiles = "<leader>sf";
        liveGrep = "<leader>sg";
        diagnostics = "<leader>sd";
        resume = "<leader>sr";
        buffers = "<leader><leader>";

        # Disable nvf's other default mappings
        findProjects = null;
        open = null;
        gitFiles = null;
        gitCommits = null;
        gitBufferCommits = null;
        gitBranches = null;
        gitStatus = null;
        gitStash = null;
        lspDocumentSymbols = null;
        lspWorkspaceSymbols = null;
        lspReferences = null;
        lspImplementations = null;
        lspDefinitions = null;
        lspTypeDefinitions = null;
        treesitter = null;
      };
    };

    lazy.plugins.telescope = {
      # Load at startup so that vim.ui.select is replaced right away
      event = [ "DeferredUIEnter" ];

      keys = [
        (bind "<leader>sk" "[S]earch [K]eymaps" "require('telescope.builtin').keymaps()")
        (bind "<leader>s." "[S]earch Recent Files" "require('telescope.builtin').oldfiles()")
        (bind "<leader>/" "[/] Fuzzily search in current buffer" ''
          require('telescope.builtin').current_buffer_fuzzy_find(
            require('telescope.themes').get_dropdown({ winblend = 10, previewer = false }))'')
        (bind "<leader>s/" "[S]earch [/] in Open Files" ''
          require('telescope.builtin').live_grep({
            grep_open_files = true, prompt_title = 'Live Grep in Open Files' })'')
        (bind "<leader>sn" "[S]earch [N]eovim files"
          "require('telescope.builtin').find_files({ cwd = vim.fn.expand('~/.config/home-manager') })"
        )
      ];
    };
  };
}
