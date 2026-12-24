{ config, pkgs, ... }:
let
  cfg = config.default_applications.mail_client;
  mail_clients = {
    evolution = {
      command = "evolution";
      entry = "org.gnome.Evolution.desktop";
      package = pkgs.evolution;
    };
    thunderbird = {
      command = "thunderbird";
      entry = "thunderbird.desktop";
      package = pkgs.thunderbird;
    };
  };
  default_mail_client = mail_clients.${cfg.program};
in
{
  config = {
    default_applications.mail_client = {
      command = default_mail_client.command;
      entry = default_mail_client.entry;
    };
    home.packages = [ default_mail_client.package ];
    programs.thunderbird.enable = cfg.program == "thunderbird";
  };
}
