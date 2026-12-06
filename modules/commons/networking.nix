{
  flake.modules.nixos.networking = {

    networking = {
      networkmanager.enable = false;

      # hand control over to systemd-networkd
      useNetworkd = true;
      useDHCP = false;
    };

    systemd.network = {
      enable = true;

      networks = {
        "10-lan" = {
          matchConfig.Name = "eno1";

          networkConfig = {
            DHCP = "ipv4";
          };

          dhcpV4Config = {
            UseHostname = false;
          };

          linkConfig.RequiredForOnline = "routable";
        };
      };
    };

    services.resolved.enable = true;

  };
}
