{
  ...
}:
{
  vim.autocomplete.blink-cmp = {
    enable = true;
    setupOpts = {
      keymap = {
        preset = "default";
        "<M-Space>" = [
          "show"
          "hide"
        ];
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
      cmdline = {
        keymap = {
          preset = "inherit";
          "<C-y>" = [ "select_and_accept" "fallback" ];
        };
        completion.menu.auto_show = false;
      };
    };
  };
}
