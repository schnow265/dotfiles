{
  pkgs,
  config,
  ...
}:
{
  programs.nvf.settings = {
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
      viAlias = false;
      vimAlias = false;
    };
  };

  home.sessionVariables = {
    MANPAGER = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim +Man!";
  };

  programs.zk.settings.tool = {
    editor = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim";
  };
}
