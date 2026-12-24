{ config, pkgs, ... }:
let
  cfg = config.default_applications;
  web_browsers = {
    brave = {
      command = "brave";
      entry = "com.brave.Browser.desktop";
      package = pkgs.brave;
    };
    firefox = {
      command = "firefox";
      entry = "firefox.desktop";
      package = pkgs.firefox;
    };
    google-chrome = {
      command = "google-chrome";
      entry = "google-chrome.desktop";
      package = pkgs.google-chrome;
    };
  };
  default_web_browser = web_browsers.${cfg.web_browser.program};
in
{
  config = {
    default_applications.web_browser = {
      command = default_web_browser.command;
      entry = default_web_browser.entry;
    };
    home.packages = [ default_web_browser.package ];
  };
}
