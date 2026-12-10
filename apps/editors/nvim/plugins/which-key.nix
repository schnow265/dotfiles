{
  ...
}:
{
  programs.nvf.settings.vim = {
    binds.whichKey = {
      enable = true;
      setupOpts = {
        preset = "helix";
      };
    };

    lazy.plugins.which-key-nvim = {
      event = [ "VimEnter" ];
    };
  };
}
