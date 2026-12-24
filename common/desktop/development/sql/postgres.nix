{ lib, config, ... }:
let
  inherit (lib) mkIf;
in
{
  options.common.development.sql.postgres.enable = lib.mkEnableOption "PostgreSQL database.";
  config = mkIf config.common.development.sql.postgres.enable {
    services = {
      postgresql = {
        enable = true;
        enableTCPIP = true;
        port = 10591;
        authentication = ''
          #type database DBuser origin_address auth_method
          local all      all     trust
          # ... other auth rules ...

          # ipv4
          host  all      all     127.0.0.1/32   trust
          # ipv6
          host  all      all     ::1/128        trust
        '';
      };
      pgadmin.enable = true;
    };
  };
}
