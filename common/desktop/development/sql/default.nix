{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib) mkIf;
in
{
  imports = [ ./postgres.nix ];
  options.common.development.sql.enable = lib.mkEnableOption "Development with SQL.";
  config = mkIf config.common.development.sql.enable {
    environment.systemPackages = with pkgs; [
      sqlite
      sqlit-tui
    ];
  };
}
