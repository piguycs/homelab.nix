{
  flake.modules.nixos.newt = { config, lib, pkgs, ... }:
  let
    inherit (config.homelab) pangolin;
  in
  {
    sops = {
      secrets = {
        newt_id = { };
        newt_secret = { };
      };

      templates."newt.env" = {
        content = ''
          NEWT_ID=${config.sops.placeholder.newt_id}
          NEWT_SECRET=${config.sops.placeholder.newt_secret}
        '';
        restartUnits = [ "newt.service" ];
      };
    };

    services.newt = {
      enable = true;
      settings = {
        endpoint = "https://${pangolin.domain}";
      };

      environmentFile = config.sops.templates."newt.env".path;
    };
  };
}
