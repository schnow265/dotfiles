{
  pkgs,
  ...
}:
{
  vim.pluginOverrides = {
    plenary-nvim = (
      pkgs.vimPlugins.plenary-nvim.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          files=$(grep -rlF 'vim.F.if_nil' --include='*.lua' .)
          [ -n "$files" ] || { echo "no matches, patch is obsolete" >&2; exit 1; }

          substituteInPlace $files --replace-fail "vim.F.if_nil" "vim.nonnil"
        '';
      })
    );
  };
}
