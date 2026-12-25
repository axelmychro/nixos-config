{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  imports = [ ./postgres.nix ];
  options.common.sql.enable = mkEnableOption "Development with SQL." // {
    default = true;
  };
  config = mkIf config.common.sql.enable {
    environment.systemPackages = with pkgs; [
      sqlite
      sqlit-tui
    ];
  };

}
