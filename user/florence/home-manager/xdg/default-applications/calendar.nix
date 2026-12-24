{ config, pkgs, ... }:
let
  calendars = {
    thunderbird = {
      command = "thunderbird";
      entry = "thunderbird.desktop";
      package = pkgs.thunderbird;
    };
    gnome-calendar = {
      command = "gnome-calendar";
      entry = "org.gnome.Calendar.desktop";
      package = pkgs.gnome-calendar;
    };
  };
  default_calendar = calendars.${config.default_applications.calendar.program};
in
{
  config = {
    default_applications = {
      calendar.command = default_calendar.command;
      calendar.entry = default_calendar.entry;
    };
    home.packages = [ default_calendar.package ];
  };
}
