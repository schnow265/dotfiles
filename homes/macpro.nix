{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    borgbackup
    ffmpeg-full
    bruno
    tesseract

    qemu

    mole-cleaner
  ];

  programs.git.settings.user.signingkey = "4EDB1104AC3BBBE6F8DB86504F446CF7BDBE3FA6";

  home.sessionVariables = {
    CMAKE_INSTALL_PREFIX = "/Users/scaletto/.local_builds/";
    HF_HUB_CACHE = "/Users/scaletto/LLama";
    CC = "/usr/bin/clang";
    CXX = "/usr/bin/clang++";
    HOMEBREW_CASK_OPTS = "--appdir='/Users/scaletto/Applications/Homebrew'";
    ASPIRE_CLI_TELEMETRY_OPTOUT = true;
  };

  home.file = {
    ".config/mole/whitelist".text = ''
      ~/.cache/huggingface/*
      ~/Library/Application Support/JetBrains*
      ~/LLama/*
    '';
    ".local/bin/fix-nix".text = ''
      #!/usr/bin/env zsh

      ZSHRC="/etc/zshrc"

      if ! grep -Fq "# Nix" "$ZSHRC" || \
         ! grep -Fq "# End Nix" "$ZSHRC"; then

        cat >> "$ZSHRC" <<'EOF'

      # Nix
      if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
        . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
      fi
      # End Nix
      EOF

        echo "Nix configuration added to $ZSHRC"
      else
        echo "Nix configuration already present in $ZSHRC"
      fi
    '';
  };
}
