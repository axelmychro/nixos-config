{
  programs.nixvim.plugins = {
    # https://www.lazyvim.org/plugins/lsp#nvim-lspconfig
    lsp = {
      enable = true;
      inlayHints = true;
    };
    # NOTE:: Enabling will throw error.
    lspconfig.enable = false;
  };
}
