{
  flake.modules.nixos.kanidm = { config, lib, pkgs, ... }:
  let
    cfg = config.homelab.kanidm;
    attrName = "kanidm_" + lib.replaceStrings [ "." ] [ "_" ] cfg.version;
  in
  {

    options.homelab.kanidm.version = lib.mkOption {
      type = lib.types.strMatching "[0-9]+\\.[0-9]+";
      example = "1.12";
      description = ''
        Version of Kanidm to use on a host. It must be upgraded gradually, one
        minor version at a time.
      '';
    };

    config.services.kanidm = {
      package = 
        pkgs.${attrName}
          or (throw "homelab.kanidm.version = \"${cfg.version}\": pkgs.${attrName} does not exist.");

      # dont enable this yet
      #server = {
      #  enable = true;
      #};
    };
  };
}
