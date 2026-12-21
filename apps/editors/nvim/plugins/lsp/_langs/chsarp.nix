{
  ...
}:
{
  extensions.csharpls-extend-lsp-nvim.enable = true;
  format.enable = true;
  format.type = [ "csharpier" ];
  lsp.servers = [ "roslyn-ls" ];
  extensions.roslyn-nvim = {
    enable = true;
  };
}
