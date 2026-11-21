{
  pkgs,
  config,
  ...
}:
let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
in
{
  programs.aria2 = {
    enable = true;
    settings = {
      dir = "${config.home.homeDirectory}/Downloads";
      save-session = "${config.home.homeDirectory}/.local/state/aria2.session";
      save-session-interval = 30;
      max-concurrent-downloads = 32;
      continue = true;
      always-resume = true;
      disk-cache = "64M";
      enable-rpc = isLinux; # enable server on linux
      max-connection-per-server = 16;
      split = 32;
      min-split-size = "8M";
    };
    systemd.enable = isLinux;
  };

  programs.aria2p = {
    enable = isLinux;
  };
}
