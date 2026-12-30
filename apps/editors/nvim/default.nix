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
    ./mnw.nix
  ];

  programs.nvf = {
    enable = true;

    settings = {
      imports = [
        ./plugin_overrides.nix

        (inputs.import-tree ./plugins)
      ];

      vim = {
        visuals.nvim-web-devicons.enable = true;

        statusline.lualine = {
          enable = true;
        };

        lineNumberMode = "number";
      };
    };
  };
}
