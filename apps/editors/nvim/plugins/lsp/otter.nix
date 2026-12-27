{ lib, ... }: let
  inherit (lib.generators) mkLuaInline;
in {
  vim = {
    lsp.otter-nvim = {
      enable = true;
      setupOpts = {
        handle_leading_whitespace = true;
        lsp.diagnostic_update_events = [ "BufWritePost" "InsertLeave" ];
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
