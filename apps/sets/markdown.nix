{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    # https://github.com/tobi/qmd
    inputs.qmd.homeModules.default
  ];

  programs.zk = {
    enable = true;
    settings = {
      notebook.dir = "${config.home.homeDirectory}/zk/";
      note = {
        default-title = "Untitled";
        extension = "md";
        filename = "{{format-date now '%Y'}}/{{format-date now '%m'}}/{{format-date now '%d'}}/{{id}}";
        id-case = "lower";
        id-charset = "hex";
        id-length = 6;
      };

      format = {
        markdown = {
          link-format = "wiki";
          hashtags = true;
          colon-tags = false;
          multiword-tags = false;
        };
      };

      tool = {
        pager = "less -FRIX";
      };
    };
    exportNotebookDir = true;
  };

  programs.qmd = {
    enable = true;
  };

  programs.pi-coding-agent.settings.packages = [
    "npm:pi-memory"
  ];

  home.activation = {
    qmdEmbeddings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      export PATH="${config.programs.qmd.package}/bin:$PATH"
      qmd update
      qmd embed
    '';

    zkIndex = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      export PATH="${pkgs.zk}/bin:$PATH"
      zk index $VERBOSE_ARG
    '';
  };
}
