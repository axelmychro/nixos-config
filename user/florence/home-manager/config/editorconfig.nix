{
  editorconfig = {
    enable = true;
    settings = {
      "*" = {
        charset = "utf-8";
        end_of_line = "lf";
        trim_trailing_whitespace = true;
        insert_final_newline = true;
        max_line_width = 80;
      };
      "*.{css,html,json,nix,xml}" = {
        indent_style = "space";
        indent_size = 2;
      };
      "*.{sh,bash}" = {
        indent_style = "tab";
        shell_variant = "posix";
        simplify = true;
        binary_next_line = true;
        function_next_line = true;
      };
    };
  };
}
