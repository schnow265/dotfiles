{
  ...
}:
{
  vim = {
    autocomplete.blink-cmp = {
      enable = true;
      setupOpts = {
        keymap = {
          preset = "default";
          "<M-Space>" = [ "show" "hide" ];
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
  };
}
