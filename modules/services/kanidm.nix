{ config, ... }:
let
  inherit (config.homelab) kanidm;
in
{
  flake.modules.nixos.kanidm = { pkgs, ... }:
  {
    config = {
      services.kanidm = {
        package = pkgs.kanidm_1_12;

        server = {
          enable = true;
          settings = {
            domain = kanidm.domain;
            origin = kanidm.url;

            bindaddress = "127.0.0.1:8443";

            tls_chain = "/var/lib/kanidm-tls/cert.pem";
            tls_key = "/var/lib/kanidm-tls/key.pem";

            # Local tunnels with the correct headers should be allowed to
            # forward traffic. This helps when we put kanidm behind Pangolin
            http_client_address_info.x-forward-for = [ "127.0.0.1" ];
          };
        };
      };

      # Self-sign a certificate for the traefik->kanidm hop. This is because
      # our intended deployment is behind Pangolin+Newt, where Pangolin handles
      # the SSL certificates for us.
      systemd.services.kanidm-tls = {
        wantedBy = [ "kanidm.service" ];
        before = [ "kanidm.service" ];

        serviceConfig = {
          Type = "oneshot";
          StateDirectory = "kanidm-tls";
          StateDirectoryMode = "0750";
          Group = "kanidm";
        };

        path = [ pkgs.openssl ];

        script = ''
          cd /var/lib/kanidm-tls
          [ -e key.pem ] || openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 \
            -nodes -days 3650 -subj "/CN=${kanidm.domain}" -keyout key.pem -out cert.pem
          chmod 0640 key.pem cert.pem
        '';
      };
    };
  };
}
