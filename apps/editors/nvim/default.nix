{
  inputs,
  config,
  pkgs,
  ...
}:
{
  imports = [
    inputs.nvf.homeModules.default
    ./neovide.nix
  ];

  programs.nvf = {
    enable = true;

    settings = {
      imports = [
        ./plugin_overrides.nix

        (inputs.import-tree ./plugins)
      ];

      mnw = {
        enable = true;
        extraBinPath = with pkgs; [
          ripgrep
          fzf
          dotnet-sdk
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

        lineNumberMode = "number";
      };
    };
  };

  home.sessionVariables = {
    MANPAGER = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim +Man!";
  };

  programs.zk.settings.tool = {
    editor = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim";
  };
}
