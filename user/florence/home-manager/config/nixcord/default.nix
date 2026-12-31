{ inputs, ... }:
if inputs ? nixcord then
  {
    imports = [ inputs.nixcord.homeModules.nixcord ];

    programs.nixcord = {
      enable = true;

      discord.phoenix = {
        enable = true;
        clientMod = "sunbird";
      };
      config.plugins.sunbird = {
        no-ads.enable = true;
        no-telemetry.enable = true;
        always-expand-roles.enable = true;
        anonymise-file-names.enable = true;
        call-timer.enable = true;
        clear-urls.enable = true;
        dearrow.enable = true;
        double-click-voice-channel.enable = true;
        message-logger.enable = true;
        no-profile-themes.enable = true;
      };
    };
  }
else
  { }
