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
        (inputs.import-tree ./config)
      ];

      vim = {
        visuals.nvim-web-devicons.enable = true;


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
