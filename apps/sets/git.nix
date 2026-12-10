{
  pkgs,
  enableGuiTools,
  ...
}:
{
  programs.git = {
    enable = true;

    settings = {
      alias = {
        l = "!lazygit";
        a = "add -p";
        dgaf = "commit -am wip";
      };

      diff.colorMoved = "default";
      init.defaultBranch = "trunk";

      core = {
        autocrlf = "input";
      };

      merge.conflictStyle = "zdiff3";
      push.autoSetupRemote = true;
      pull.ff = "only";

      delta = {
        navigate = true;
        line-numbers = true;
        hyperlinks = true;
        side-by-side = true;
      };

      commit.gpgsign = true;
      tag.gpgSign = true;

      git-bug.git-transport = "git";
    };

    lfs.enable = true;
  };

  home.file.".local/bin/git-export" = {
    text = ''
      git archive --format=zip --output=export.zip HEAD -- .
    '';
    executable = true;
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  home.packages =
    with pkgs;
    [
      lazygit
      git-bug
    ]
    ++ lib.optionals enableGuiTools [
      (sourcegit.overrideAttrs (oldAttrs: {
        runtimePathDeps = (oldAttrs.runtimePathDeps or [ ]) ++ [
          git-lfs
          gnupg
        ];
      }))
    ];
}
