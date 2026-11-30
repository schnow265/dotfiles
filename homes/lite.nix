{ config, pkgs, ... }:

{
  home.sessionVariables = {
    GUIX_LOCPATH = "$HOME/.guix-profile/lib/locale";
  };

  home.packages = [];
}
