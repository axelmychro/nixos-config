{
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        enable = true;
        settings = {
          # https://www.lazyvim.org/plugins/formatting#conformnvim
          default_format_opts = {
            timeout_ms = 3000;
            async = false;
            quiet = false;
            lsp_format = "fallback";
          };
          # https://github.com/stevearc/conform.nvim#setup
          format_on_save = {
            lsp_fallback = true;
            timeout_ms = 500;
          };
          formatters.injected.options.ignore_errors = true;
        };
      };
      lint.enable = true;
    };
    keymaps = [
      {
        key = "<leader>cF";
        action = "<cmd>lua require('conform').format({ format_injected_lang = true })<cr>";
        mode = [
          "n"
          "x"
        ];
        options.desc = "Format Injected Langs";
      }
    ];
  };
}
