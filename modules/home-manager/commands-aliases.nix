{ lib, config, ... }: {
  options.my.commands_aliases = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = { };
    description = "Shared command aliases applied across shells.";
  };
  config.programs = {
    bash.shellAliases = lib.mkDefault config.my.commands_aliases;
    zsh.shellAliases = lib.mkDefault config.my.commands_aliases;
    fish.shellAbbrs = lib.mkDefault config.my.commands_aliases;
  };

}
