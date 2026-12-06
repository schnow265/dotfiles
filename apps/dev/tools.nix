{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    uv
    ninja
    ccache
    meson
    cmake
  ];
}
