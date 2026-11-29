{ config, pkgs, ... }:

{
  home.sessionVariables = {
    SSL_CERT_FILE="/etc/ssl/ca-bundle.pem";
    GIT_SSL_CAINFO="/etc/ssl/ca-bundle.pem";
  };

  home.packages = [];
}
