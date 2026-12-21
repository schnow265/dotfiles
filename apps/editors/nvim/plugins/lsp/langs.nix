{ lib, ... }:
let
  languages = [
    "csharp"
    "elixir"
    "json"
    "lua"
    "markdown"
    "nix"
    "python"
    "toml"
  ];

  lsps = [
    "harper"
  ];

  mkLangModule =
    lang:
    let
      path = ./_langs + "/${lang}.nix";
    in
    lib.optional (builtins.pathExists path) (
      args:
      let
        imported = import path;
      in
      {
        vim.languages.${lang} = if lib.isFunction imported then imported args else imported;
      }
    );
in
{
  imports = lib.concatMap mkLangModule languages;

  vim.languages = lib.genAttrs languages (_: {
    enable = true;
  });

  vim.lsp.presets = lib.genAttrs lsps (_: {
    enable = true;
  });
}
