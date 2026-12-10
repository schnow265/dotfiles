{
  pkgs,
  enableGuiTools ? false,
  inputs,
  config,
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
  imports = [ inputs.nvf.homeModules.default ];

  programs.nvf = {
    enable = true;

    settings = {
      vim = {
        visuals.nvim-web-devicons.enable = true;

        binds.whichKey = {
          enable = true;
          setupOpts = {
            preset = "helix";
          };
        };

        viAlias = true;
        vimAlias = true;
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

        statusline.lualine = {
          enable = true;
        };

        autocomplete.blink-cmp = {
          enable = true;
          setupOpts = {
            keymap = {
              preset = "default";
              "<M-Space>" = [ "show" ];
            };
            sources.default = [
              "lsp"
              "path"
              "snippets"
            ];
            completion = {
              documentation.auto_show = true;
              documentation.auto_show_delay_ms = 500;
            };
            signature.enabled = true;
          };
        };

        telescope = {
          enable = true;
          extensions = [
            {
              name = "fzf";
              packages = [ pkgs.vimPlugins.telescope-fzf-native-nvim ];
            }
            {
              name = "ui-select";
              packages = [ pkgs.vimPlugins.telescope-ui-select-nvim ];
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

        lazy.plugins = {
          "namu.nvim" = {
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

          which-key-nvim = {
            event = [ "VimEnter" ];
          };
          telescope = {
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
      };
    };
  };

  programs.neovide = {
    enable = enableGuiTools;

    settings = {
      fork = true;
      neovim-bin = "${config.programs.nvf.finalPackage}/bin/nvim";
    };
  };

  home.sessionVariables = {
    MANPAGER = "${config.programs.nvf.finalPackage}/bin/nvim +Man!";
  };

  programs.zk.settings.tool = {
    editor = "${config.programs.nvf.finalPackage}/bin/nvim";
  };
}
