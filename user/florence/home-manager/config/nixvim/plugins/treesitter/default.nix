{
  programs.nixvim.plugins = {
    treesitter = {
      enable = true;
      indent.enable = true;
      highlight.enable = true;
      folding.enable = false;
    };
    treesitter-textobjects.enable = true;
    ts-autotag.enable = true;
  };
}
