{
  imports = [ ./trouble.nix ];
  programs.nixvim.plugins = {
    gitsigns.enable = true;
    todo-comments.enable = true;
    which-key.enable = true;
  };
}
