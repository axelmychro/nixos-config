{ pkgs, ... }: {
  home.packages = with pkgs; [ clang-tools ];

  # C and C++ support is built-in to Zed!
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
