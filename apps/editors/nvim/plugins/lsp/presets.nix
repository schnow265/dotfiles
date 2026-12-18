{ lib, ... }:
let
  lspServers = [
    "csharp_ls"
    "elixir-ls"
    "harper"
    "lua-language-server"
    "nil"
    "nixd"
    "ruff"
    "ty"
  ];
in
{
  programs.nvf.settings.vim.lsp.presets =
    lib.genAttrs lspServers (_: { enable = true; });
}
