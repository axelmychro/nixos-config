{
  lib,
  pkgs,
  config,
  ...
}:
let
  cfg = config.common.development.sql;
in
{
  options.common.development.sql = {
    enable = lib.mkEnableOption "Development with SQL.";
    postgres.enable = lib.mkEnableOption "PostgreSQL database.";
  };
  config = lib.mkMerge [
    (lib.mkIf cfg.enable {
      environment.systemPackages = with pkgs; [
        sqlite
        sqlit-tui
      ];
    })

    (lib.mkIf (cfg.enable && cfg.postgres.enable) {
      services = {
        postgresql = {
          enable = true;
          enableTCPIP = true;
          port = 10591;
          authentication = pkgs.lib.mkOverride 10 ''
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
    })
  ];
}
