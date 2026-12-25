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
  options.common.sql.enable = lib.mkEnableOption "Development with SQL.";
  config = mkIf config.common.sql.enable {
    environment.systemPackages = with pkgs; [
      sqlite
      sqlit-tui
    ];
  };
}
