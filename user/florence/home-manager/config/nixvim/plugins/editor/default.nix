{
  programs.nixvim.plugins = {
    grug-far.enable = true;
    flash.enable = true;
    which-key.enable = true;
    gitsigns.enable = true;
    imports = [ ./trouble.nix ];
    todo-comments.enable = true;

    # extras
    aerial.enable = true;
    telescope.enable = true;
    edgy.enable = true;
  };
}
