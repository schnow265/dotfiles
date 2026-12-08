{
  pkgs,
  aiAdditions ? false,
  lib,
  ...
}:
let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;

  llama-cpp = pkgs.llama-cpp.overrideAttrs(old: {
    patches = (old.patches or []) ++ [
    ];
  });
in
{
  home.packages = with pkgs; [
    llama-cpp
    python314Packages.huggingface-hub # hf cli
  ] ++ lib.optionals isDarwin [
    python314Packages.mlx-lm
  ];

  programs.pi-coding-agent = {
    enable = aiAdditions;
    extraPackages = with pkgs; [
      nodejs
    ];

    mutableSettings = true;

    settings = {
      defaultProvider = "llama.cpp";
      defaultModel = "LiquidAI/LFM2.5-1.2B-Thinking-GGUF:Q8_0";
      packages = [
        "npm:pi-subagents"
        "npm:pi-web-access"
        "npm:openwiki"
        "npm:pi-lens"
      ];
      retry = {
        enabled = true;
        maxRetries = 3;
      };
    };
  };

  home.sessionVariables = {
    # diabale update checks
    PI_SKIP_VERSION_CHECK = "1";
  };
}
