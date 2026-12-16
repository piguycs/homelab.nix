{ config, ... }:
let
  inherit (config.homelab) forgejo;
  inherit (config.flake.modules) nixos;
in
{
  flake.modules.nixos.forgejo = {
    imports = [ nixos.postgres ];

    services.forgejo = {
      enable = true;

      database.type = "postgres";

      # Not enabled unless needed, and none of my personal repos use it. I
      # could figure out how to offload the LFS stuff to a second drive, as the
      # main drive on my current server is also not big...
      lfs.enable = false;

      settings = {
        server = {
          DOMAIN = forgejo.domain;
          ROOT_URL = "https://${forgejo.domain}/";

          HTTP_ADDR = "127.0.0.1";
          HTTP_PORT = 3000;

          START_SSH_SERVER = true;
          SSH_DOMAIN = forgejo.ssh.domain;
          SSH_PORT = forgejo.ssh.port;
          SSH_LISTEN_HOST = "0.0.0.0";
          SSH_LISTEN_PORT = forgejo.ssh.port;
        };

        service.DISABLE_REGISTRATION = true;
        session.COOKIE_SECURE = true;

        # Action runners will probably be set up on a k3s cluster, so this
        # stays disabled unless I set that one up.
        actions.ENABLED = false;
      };
    };
  };
}
