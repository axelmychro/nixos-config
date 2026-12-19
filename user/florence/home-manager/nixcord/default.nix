{ inputs, ... }: {
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;

    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };
  };
}
