{
  pkgs,
  enableGuiTools ? false,
  inputs,
  config,
  ...
}:
{
  home.file.".config/nvim".source = inputs.nvimConfig;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    autowrapRuntimeDeps = true;

    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;

    sideloadInitLua = true;

    extraPackages = with pkgs; [
      tree-sitter
      git
      luarocks
      lua5_1
      wget
      fd
      ripgrep

      # mason.nvim package managers
      go
      cargo
    ];

    withNodeJs = true;
    withPython3 = true;
    withRuby = true;
  };

  programs.neovide = {
    enable = enableGuiTools;

    settings = {
      fork = true;
      neovim-bin = "${config.programs.neovim.finalPackage}/bin/nvim";
    };
  };

  home.sessionVariables = {
    MANPAGER = "${config.programs.neovim.finalPackage}/bin/nvim +Man!";
  };

  programs.zk.settings.tool = {
    editor = "${config.programs.neovim.finalPackage}/bin/nvim";
  };

  programs.topgrade.settings.vim = {
    vim_pack_prune = true;
    #show_output = true;
  };
}
