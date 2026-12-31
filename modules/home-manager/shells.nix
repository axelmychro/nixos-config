{ lib, config, ... }: {
  options.shells.commands_aliases = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = { };
    description = "Shared commands aliases applied across shells.";
  };
  config.programs = {
    bash = {
      enable = true;
      # BUG: Enabling completion means that if you enter bash from fish,
      #      it will throw a `shopt` error and PS1 will be broken.
      enableCompletion = false;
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
