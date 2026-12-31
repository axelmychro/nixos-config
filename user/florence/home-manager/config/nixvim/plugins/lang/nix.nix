{ pkgs, grammars_pkgs, ... }: {
  home.packages = [ pkgs.nixfmt ];

  programs.nixvim.plugins = {
    nix.enable = true;
    lsp.servers.nixd.enable = true;
    conform-nvim.settings.formatters_by_ft.nix = [ "nixfmt" ];
    treesitter.grammarPackages = [ grammars_pkgs.nix ];
  };
}
