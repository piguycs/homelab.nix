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
  };

  config.homelab = {
    domain = "lab.piguy.nl";
    pangolin.domain = "pangolin.${config.homelab.domain}";

    # This one will not share the *.lab.piguy.nl pattern, as the intention is
    # for this one to be a lot more immutable compared to all of the others.
    kanidm.domain = "auth.piguy.nl";
  };
}
