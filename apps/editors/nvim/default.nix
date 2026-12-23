{
  enableGuiTools ? false,
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
in
{
  imports = [
    inputs.nvf.homeModules.default

    # overrides the neovim version, requires higher attr set.
    ./version.nix
  ];

  programs.nvf = {
    enable = true;

    settings = {
      imports = [
        ./neovide.nix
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

  programs.neovide = {
    enable = enableGuiTools;

    settings = {
      fork = true;
      neovim-bin = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim";

      # macOS stuff
      system-native-tabs = true;
      system-pinned-hotkey = "ctrl+shift+z";
      system-switcher-hotkey = "ctrl+shift+n";
    };
  };

  home.sessionVariables = {
    MANPAGER = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim +Man!";
  };

  programs.zk.settings.tool = {
    editor = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim";
  };
}
