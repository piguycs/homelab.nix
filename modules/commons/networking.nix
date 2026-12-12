{
  flake.modules.nixos.networking = { config, ... }: {

    networking = {
      networkmanager.enable = false;

      # hand control over to systemd-networkd
      useNetworkd = true;
      useDHCP = false;

      nftables.enable = true;

      firewall = {
        enable = true;

        trustedInterfaces = [ config.services.tailscale.interfaceName ];
      };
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

    services.tailscale = {
      enable = true;
      openFirewall = true;
    };

    systemd.services.tailscaled.environment.TS_DEBUG_FIREWALL_MODE = "nftables";
  };
}
