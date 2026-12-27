{ lib, ... }: let
  inherit (lib.generators) mkLuaInline;
in {
  settings.Lua = {
    runtime.version = "LuaJIT";
    workspace.library = [ (mkLuaInline "vim.env.VIMRUNTIME") ];
  };
}
