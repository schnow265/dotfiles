{
  pkgs,
  ...
}:
{
  vim = {
    startPlugins = with pkgs.vimPlugins; [
      zk-nvim
    ];
  };
}
