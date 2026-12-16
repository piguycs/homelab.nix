{
  flake.modules.nixos.postgres = { pkgs, ... }: {
    services.postgresql = {
      enable = true;
      package = pkgs.postgresql_19;
    };

    services.postgresqlBackup = {
      enable = true;
      backupAll = true;
      compression = "zstd";
    };
  };
}
