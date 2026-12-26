{ lib, ... }:
let
  languages = [
    "clang"
    "cmake"
    "csharp"
    "elixir"
    "env"
    "fsharp"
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
      { lib, ... }@args:
      let
        imported = import path;
        value = if lib.isFunction imported then imported args else imported;
      in
      {
        vim.languages.${lang} = removeAttrs value [ "runtimeDeps" ];
        my.runtimeDeps.${lang} = value.runtimeDeps or [ ];
      }
    );
in
{
  imports = [ ./_lib/runtime-deps.nix ] ++ lib.concatMap mkLangModule languages;

  vim.languages = lib.genAttrs languages (_: {
    enable = true;
  });

  vim.lsp.presets = lib.genAttrs lsps (_: {
    enable = true;
  });
}
