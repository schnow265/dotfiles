{
  pkgs,
  username,
  enableGuiTools ? false,
  ...
}:
let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;

  path = if isDarwin then "/Users" else "/home";

  homeDir = "${path}/${username}";
in
{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  #
  # Paths set automagically
  home.username = username;
  home.homeDirectory = homeDir;

  programs.zsh.envExtra = ''
    export PATH="${homeDir}/.local/bin:$PATH"
  '';

  programs.git.settings.user = {
    name = "schnow265";
    email = "schnow265@schnow265.dev";
  };

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = with pkgs; [
    btop
    tlrc

    # Nix Utilities
    nh
    tack

    python314Packages.httpie
  ];

  home.sessionVariables = {
    # other ones
    HF_HUB_DISABLE_XET = "1";
    UV_TORCH_BACKEND = "auto";
  };

  home.file = {
    ".config/nix/nix.conf".text = ''
      experimental-features = nix-command flakes
      upgrade-nix-store-path-url = https://install.determinate.systems/nix-upgrade/stable/universal
    '';
  };

  home.shell.enableShellIntegration = true;

  programs.ghostty = {
    enable = enableGuiTools;
    package = (if isLinux then pkgs.ghostty else pkgs.ghostty-bin);

    installBatSyntax = true;
    settings = {
      #theme = "Nvim Dark";
      font-family = "JetBrains Mono";
      font-family-bold = "JetBrains Mono";
      font-family-italic = "JetBrains Mono";
      font-family-bold-italic = "JetBrains Mono";
      font-feature = "-calt, -liga, -dlig";
      gtk-titlebar = false;
      macos-secure-input-indication = false;
      auto-update = "off";
    };
  };

  programs.topgrade = {
    enable = true;
    settings = {
      misc = {
        cleanup = true;
        assume_yes = true;

        ask_retry = false;
        auto_retry = 1;

        first = [
          "nix"
          "git_repos"
          "home_manager"
        ];

        disable = [
          "system"
          "shell"
          "pnpm"
          "mise"
          "node"
          "tmux"
        ]
        ++ pkgs.lib.optionals isLinux [
          "config_update"
        ]
        ++ pkgs.lib.optionals isDarwin [
          "ruby_gems"
          "gem"
        ];

        ignore_failures = [
          "powershell"
          "nix"
          "vcpkg"
        ]
        ++ pkgs.lib.optionals isDarwin [
          "containers"
          "vagrant"
        ];

        nix_handler = "autodetect";
      };

      git = {
        max_concurrency = 10;
        repos = [
          "~/Projects/*/"
          "~/.config/home-manager/"
        ];
        arguments = "--ff-only";
        fetch_only = true;
        fallback_to_fetch_default = true;
      };
      mandb.enable = true;
      brew = {
        greedy_cask = true;
      };
      cargo = {
        git = true;
        locked = true;
      };
      rustup = {
        channels = [ ];
      };
      flatpak = {
        use_sudo = true;
      };
    };
  };

  programs.keepassxc = {
    enable = enableGuiTools;
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
