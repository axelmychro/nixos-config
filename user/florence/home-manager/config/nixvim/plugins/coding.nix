{
  programs.nixvim.plugins = {
    mini-pairs.enable = true;
    ts-comments.enable = true;

    # extras
    blink-cmp = {
      enable = true;
      settings.keymap.preset = "enter";
    };
    friendly-snippets.enable = true;
    blink-compat.enable = true;
  };
}
