{
  enableGuiTools ? false,
  inputs,
  config,
  ...
}:
{
  imports = [
    inputs.nvf.homeModules.default

    (inputs.import-tree ./plugins)
  ];

  programs.nvf = {
    enable = true;

    settings = {
      vim = {
        visuals.nvim-web-devicons.enable = true;

        viAlias = true;
        vimAlias = true;

        statusline.lualine = {
          enable = true;
        };
      };

      imports = [
        ./neovide.nix
      ];
    };
  };

  programs.neovide = {
    enable = enableGuiTools;

    settings = {
      fork = true;
      neovim-bin = "${config.programs.nvf.finalPackage}/bin/nvim";
    };
  };

  home.sessionVariables = {
    MANPAGER = "${config.programs.nvf.finalPackage}/bin/nvim +Man!";
  };

  programs.zk.settings.tool = {
    editor = "${config.programs.nvf.finalPackage}/bin/nvim";
  };
}
