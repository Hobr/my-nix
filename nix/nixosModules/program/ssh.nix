{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.sys.program.ssh;
  user = config.sys.user.name;
in
{
  options.sys.program.ssh.enable = mkEnableOption "enable";

  config = mkIf cfg.enable {
    services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };

    users.users.${user}.openssh.authorizedKeys.keys = [
      # OnePlus
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDT8a9c9rf4wSMuABNnfXsESU17otCZdk/ckJ1nNTN/iiAAKvgVuXTTDbAy5SnLHyU3b7kOcCAxrqbkISm5iOrJFm0IsyTXcB5Va4h6y5o6K757qXO/vZos3qBktRvpWeBP0V44QjykRc0A8D+J0bBAYu3qzZ2OyyS5pwujmPLsNn7xIKfvO5O79WoV7AieZZSlu1bIxD+axjxmX6USgnhwKhq1KOQ0UTsY8IBTdCD5ZPXqSF5StifiesK8r7UtJQcGKSvmKpsFr1f4zJMmYYPPNeKWcG9QqAWY9z6xDyB/SzUUhDqwPpcav8Q9sWnYb/ZHz9ISn6vrrKj1Gjh+YoGwh7mu1zU3lKc8NaQCjFen5SKFx3o18Tn8hR71En+szAT5r8vGzodT3cOEItppcp/i+znnwbXqXRce1HAd9cA49ApKjT2Ezd253nkISLOoA/8+1RhsaPBapwuGf5gA5gPOXn+Bi11qQh0WENAyFNMsBHfdbAH6RQm43o9FXtrwJm5wP3N/p5PxvKXxTY+/jL2cGu3iu/cMBQhGH1ThsQ3DRPgfl9SeWgxwHIT3WkniQ1Ki/7ldxrMTUBMjXN4GNR3HzxjGSSLJ11YogDCYjnhnJ09uEJhqzPOIh7lMtm8jNn5pMFwZEweAx1l3QAf8CXqz4zjfB8A0XaoRBCgZrR95vQ=="
    ];

    home-manager.users.${user} = {
      programs.ssh = {
        enable = true;
        enableDefaultConfig = false;

        settings = {
          "github.com" = mkIf config.sys.program.proxy.enable {
            HostName = "ssh.github.com";
            User = "git";
            Port = 443;
            addKeysToAgent = "yes";
            identityFile = "~/.ssh/id_ed25519";
            identitiesOnly = true;
            ProxyCommand = "${pkgs.netcat}/bin/nc -v -x 127.0.0.1:7891 %h %p";
          };

          "kanade" = {
            HostName = "10.1.127.2";
            User = "kanade";
            Port = 22;
          };

          "*" = {
            addKeysToAgent = "yes";
          };
        };
      };

      home.sessionVariables = {
        SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/gcr/ssh";
      };
    };
  };
}
