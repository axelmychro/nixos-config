{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf mkMerge;
  cfg = config.desktop.sql;
in
{
  options.desktop.sql = {
    enable = mkEnableOption "Development with SQL." // {
      default = true;
    };
    postgres.enable = mkEnableOption "PostgreSQL database.";
  };

  config = mkMerge [
    (mkIf cfg.enable {
      environment.systemPackages = with pkgs; [
        sqlite
        sqlit-tui
      ];
    })

    (mkIf (cfg.enable && cfg.postgres.enable) {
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
    })
  ];
}
