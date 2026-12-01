{ lib, ... }:
{
  options.homelab = {
    domain = lib.mkOption { type = lib.types.str; };
  };

  config.homelab = {
    domain = "home.piguy.nl";
  };
}
