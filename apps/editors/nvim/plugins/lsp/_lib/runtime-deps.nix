{ lib, config, ... }:
{
  options.my.runtimeDeps = lib.mkOption {
    type = lib.types.attrsOf (lib.types.listOf lib.types.package);
    default = { };
    description = "Runtime dependencies added by each language.";
  };

  config.mnw.extraBinPath = lib.concatLists (lib.attrValues config.my.runtimeDeps);
}
