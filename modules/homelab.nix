{ lib, ... }:
{
  options.homelab = {
    domain = lib.mkOption { type = lib.types.str; };
  };

  config.homelab = {
    domain = "oven.piguy.nl";
  };
}
