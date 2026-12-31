{ pkgs, grammars_pkgs, ... }: {
  home.packages = [ pkgs.black ];

  programs.nixvim = {
    plugins = {
      lsp.servers = {
        pyright.enable = true;
        ruff.enable = true;
      };
      conform-nvim.settings.formatters_by_ft.python = [ "black" ];
      treesitter.grammarPackages = [ grammars_pkgs.python ];
    };
  };
}
