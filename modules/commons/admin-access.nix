{
  flake.modules.nixos.admin-access = { config, lib, ... }: {
    users.users.admin = {
      isNormalUser = true;
      description = "admin";

      extraGroups =
        lib.optional config.networking.networkmanager.enable "networkmanager"
        ++ [ "wheel" ];

      openssh.authorizedKeys.keys = import ../_ssh-keys.nix;
    };

    services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = false;
      };
    };
  };
}
