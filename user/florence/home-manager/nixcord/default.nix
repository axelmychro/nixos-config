{ inputs, pkgs, ... }: {
  imports = [ inputs.nixcord.homeModules.default ];

  programs.nixcord = {
    enable = true;

    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };
  };
}
