{
  pkgs,
  ...
}:
{
  format.enable = true;
  format.type = [ "csharpier" ];
  lsp.servers = [ "roslyn-ls" ];
  extensions.roslyn-nvim = {
    enable = true;
  };
  runtimeDeps = [ pkgs.dotnet-sdk ];
}
