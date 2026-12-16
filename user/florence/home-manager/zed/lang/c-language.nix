{ pkgs, ... }: {
  home.packages = with pkgs; [ clang-tools ];

  # NOTE: C and C++ support is built-in to Zed,
  #       No extension needed.
  programs.zed-editor.userSettings.languages = {
    "C" = {
      language_servers = [ "clangd" ];
      formatter.external.command = "clang-format";
    };

    "C++" = {
      language_servers = [ "clangd" ];
      formatter.external.command = "clang-format";
    };
  };
}
