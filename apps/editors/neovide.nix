{
  pkgs,
  config,
  enableGuiTools ? false,
  ...
}:
let
  # Decided at build time, replacing the runtime os_uname() check
  mod = if pkgs.stdenv.hostPlatform.isDarwin then "D" else "C";

  # nvf defaults to silent = true, which stops the command line redrawing on paste
  bind = mode: key: action: {
    inherit mode key action;
    silent = false;
  };
in
{
  programs.neovide = {
    enable = enableGuiTools;

    settings = {
      fork = true;
      neovim-bin = "${config.programs.nvf.settings.mnw.finalPackage}/bin/nvim";

      # macOS stuff
      system-native-tabs = true;
      system-pinned-hotkey = "ctrl+shift+z";
      system-switcher-hotkey = "ctrl+shift+n";
    };
  };

  programs.nvf.settings.vim = {
    options.guifont = "SauceCodePro Nerd Font:h15";

    globals = {
      # All animations off
      neovide_position_animation_length = 0;
      neovide_cursor_animation_length = 0;
      neovide_cursor_trail_size = 0;
      neovide_cursor_animate_in_insert_mode = false;
      neovide_cursor_animate_command_line = false;
      neovide_scroll_animation_far_lines = 0;
      neovide_scroll_animation_length = 0;

      neovide_progress_bar_enabled = true;
      neovide_theme = "dark";

      # Only has an effect on macOS
      neovide_input_macos_option_key_is_meta = "only_left";
    };

    keymaps = [
      (bind "n" "<${mod}-s>" ":w<CR>")
      (bind "x" "<${mod}-c>" "\"+y")
      (bind [ "n" "x" ] "<${mod}-v>" "\"+P")
      (bind [ "i" "c" ] "<${mod}-v>" "<C-R><C-O>+")
      (bind "t" "<${mod}-v>" "<C-\\><C-N>\"+Pi")
    ];
  };
}
