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
  vim.lsp.presets =
    lib.genAttrs lspServers (_: { enable = true; });
}
