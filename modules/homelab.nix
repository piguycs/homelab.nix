{ config, lib, ... }:
{
  options.homelab = {
    domain = lib.mkOption { type = lib.types.str; };

    kanidm = {
      domain = lib.mkOption { type = lib.types.str; };
      url = lib.mkOption {
        type = lib.types.str;
        readOnly = true;
        default = "https://${config.homelab.kanidm.domain}";
      };
    };

    pangolin.domain = lib.mkOption { type = lib.types.str; };

    forgejo = {
      domain = lib.mkOption { type = lib.types.str; };
      ssh = {
        domain = lib.mkOption { type = lib.types.str; };
        port = lib.mkOption { type = lib.types.port; };
      };
    };
  };

  config.homelab = {
    domain = "lab.piguy.nl";

    pangolin.domain = "pangolin.${config.homelab.domain}";

    forgejo = {
      domain = "git.${config.homelab.domain}";

      # SSH access via tailscale, will replace it with TCP forwarding from
      # Pangolin in a future update to the infra.
      ssh = {
        domain = "sheena-01.tail4ca232.ts.net";
        port = 2222;
      };
    };

    # This one will not share the *.lab.piguy.nl pattern, as the intention is
    # for this one to be a lot more immutable compared to all of the others.
    kanidm.domain = "auth.piguy.nl";
  };
}
