{ pkgs, grammars_pkgs, ... }: {
  home.packages = [ pkgs.kdlfmt ];

  programs.nixvim.plugins = {
    conform-nvim.settings.formatters_by_ft.kdl = [ "kdlfmt" ];
    treesitter.grammarPackages = [ grammars_pkgs.kdl ];
  };
}
