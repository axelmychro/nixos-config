{ lib, config, ... }: {
  options.shells.commands_aliases = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = { };
    description = "Shared commands aliases applied across shells.";
  };
  config.programs = {
    bash = {
      enable = true;
      shellAliases = config.shells.commands_aliases;
    };
    zsh = {
      enable = true;
      shellAliases = config.shells.commands_aliases;
    };
    fish = {
      enable = true;
      shellAbbrs = config.shells.commands_aliases;
    };
  };

}
