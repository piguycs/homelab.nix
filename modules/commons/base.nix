{
  flake.modules.nixos.base = { pkgs, ... }: {
    boot.kernelPackages = pkgs.linuxPackages_latest;

    boot.loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
      };

      efi.canTouchEfiVariables = true;
    };

    nix.settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
    };

    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };

    nixpkgs.config.allowUnfree = false;
    environment.systemPackages = with pkgs; [
      ghostty.terminfo
    ];
  };
}
