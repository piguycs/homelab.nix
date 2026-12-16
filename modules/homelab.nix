{ config, lib, ... }:
{
  options.homelab = {
    domain = lib.mkOption { type = lib.types.str; };
    pangolin.domain = lib.mkOption { type = lib.types.str; };
  };

  config.homelab = {
    domain = "lab.piguy.nl";
    pangolin.domain = "pangolin.${config.homelab.domain}";
  };
}
