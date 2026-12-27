{
  pkgs,
  inputs,
  aiAdditions ? false,
  lib,
  ...
}:
let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
in
{
  home.packages = with pkgs; [
    llama-cpp
    python314Packages.huggingface-hub # hf cli
  ] ++ lib.optionals isDarwin [
    python314Packages.mlx-lm
  ];
}
