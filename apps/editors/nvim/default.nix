{
  enableGuiTools ? false,
  inputs,
  config,
  pkgs,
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
      mnw = {
        enable = true;
        extraBinPath = with pkgs; [
          ripgrep
          fzf
        ];
        aliases = [
          "vi"
          "vim"
        ];
      };

      vim = {
        visuals.nvim-web-devicons.enable = true;

        viAlias = false;
        vimAlias = false;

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
      neovim-bin = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim";
    };
  };

  home.sessionVariables = {
    MANPAGER = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim +Man!";
  };

  programs.zk.settings.tool = {
    editor = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim";
  };
}
