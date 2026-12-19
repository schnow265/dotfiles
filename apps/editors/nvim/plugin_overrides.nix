{
  pkgs,
  ...
}:
{
  vim.pluginOverrides = {
    plenary-nvim = pkgs.fetchFromGitHub {
      owner = "schnow265";
      repo = "plenary.nvim";
      rev = "patch-nvim-api";
      hash = "sha256-V+/VJZvN+gm2yml07iQ/aB8REpP4dVD439FbwAzDzWA=";
    };
  };
}
