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
    "query"
    "toml"
  ];

  lsps = [
    "harper"
  ];

  # Each name is enabled as `vim.lsp.servers.<name>`, and configured by
  # `./_servers/<name>.nix` if that file exists.
  servers = [
    "lua-language-server"
  ];

  # Imports `dir/<name>.nix` (if present) as the value of `vim.<path>.<name>`.
  # The file may be a plain attrset or a module-style function, and may set
  # `runtimeDeps` to add packages to Neovim's PATH.
  mkModule =
    dir: path: name:
    let
      file = dir + "/${name}.nix";
    in
    lib.optional (builtins.pathExists file) (
      { lib, pkgs, ... }@args:
      let
        imported = import file;
        value = if lib.isFunction imported then imported args else imported;
      in
      {
        vim = lib.setAttrByPath (path ++ [ name ]) (removeAttrs value [ "runtimeDeps" ]);
        my.runtimeDeps.${name} = value.runtimeDeps or [ ];
      }
    );
in
{
  imports = [
    ./_lib/runtime-deps.nix
  ]
  ++ lib.concatMap (mkModule ./_langs [ "languages" ]) languages
  ++ lib.concatMap (mkModule ./_servers [
    # path to lsp.servers
    "lsp"
    "servers"
  ]) servers;

  vim.languages = lib.genAttrs languages (_: {
    enable = true;
  });

  vim.lsp.presets = lib.genAttrs lsps (_: {
    enable = true;
  });
}
