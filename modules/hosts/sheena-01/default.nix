{ config, inputs, ... }:
let
  inherit (config.flake.modules) nixos;
  inherit (inputs.nixpkgs) lib;
in
{
  flake.nixosConfigurations.sheena-01 = lib.nixosSystem {
    modules = [ nixos.sheena-01 ];
  };

  flake.modules.nixos.sheena-01 = {
    imports = [
      nixos.base
      nixos.networking
      nixos.locale
      nixos.admin-access

      nixos.secrets

      nixos.newt
      nixos.kanidm
      nixos.forgejo

      ./_hardware.nix
    ];

    sops.defaultSopsFile = ./secrets.yaml;

    networking.hostName = "sheena-01";

    system.stateVersion = "26.05"; # DO NOT CHANGE
  };
}
