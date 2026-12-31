{
  xdg.configFile."kitty/kitty.conf".text = ''
    hide_window_decorations titlebar-only
    font_family             GoMono Nerd Font
    font_size               12.0
    background_opacity      0.95

    ${builtins.readFile ./kitty-rose_pine.conf}
  '';
}
