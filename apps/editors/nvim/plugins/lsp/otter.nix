{ lib, ... }: let
  inherit (lib.generators) mkLuaInline;
in {
  vim = {
    lsp.otter-nvim = {
      enable = true;
      setupOpts = {
        handle_leading_whitespace = true;
        lsp = {
          diagnostic_update_events = [ "BufWritePost" "InsertLeave" ];
          root_dir = mkLuaInline /* lua */ ''
            function(_, bufnr)
              return vim.fs.root(bufnr or 0, {
                ".git",
                "devenv.nix",
                "devenv.yml",
                "mise.toml",
                "pyproject.toml",
              }) or vim.fn.getcwd(0)
            end
          '';
        };
        verbose = false;
      };
    };

    autocmds = [
      {
        event = [ "BufEnter" ];
        desc = "Activate otter for embedded languages";
        command = "OtterActivate";
      }
    ];
  };
}
