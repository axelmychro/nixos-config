{
  imports = [
    ./bufferline.nix
    ./snacks.nix
  ];
  programs.nixvim.plugins = {
    lualine.enable = true;
    noice = {
      enable = true;
      settings.presets = {
        bottom_search = true;
        command_palette = true;
        long_message_to_split = true;

        inc_rename = false;
        lsp_doc_border = false;
      };
    };
    mini-icons.enable = true;
    nui.enable = true;

    # extras
    indent-blankline.enable = true;
    mini-animate.enable = true;
    mini-indentscope.enable = true;
    mini-starter = {
      enable = true;
      settings.header = ''
                 ⣠⣀
                ⢰⠃⡬⢷⢤⡀          ⣀⣤⣤
                ⡿⡐⠁⠔⠒⠛⠒⠂ ⠐⠂⠉⠑⢦⠖⢯⠭⢄⣻
         ⣀⡄⠤⠐⡂⣈ ⣲ ⠚⠉     ⠈⠉⠂ ⠆⠱⡉ ⢀⣿
         ⢈⡱⠻⠎⠓⠈⢁⠃ ⡌   ⡀      ⠄ ⠈⠔⢹⠛⡄
              ⢠⠃ ⡘ ⡄ ⡜⠁         ⠈⠏ ⢳
             ⢠⠃ ⢠⡃⠸⢃⣰⠅       ⠠   ⠘⡀⠈⡇
             ⡏⣀ ⡈⣿⠶⣉⣷⡀⠸ ⣀⢀⣀⣀⣇⡀  ⢈⣀⢰ ⡇
             ⠁⢸ ⠃⠃⠰⣁⢀⣹  ⠁⣋⣀⡘⡆   ⡆ ⠉
              ⢸⣾ ⠸⡀⣠⣶⣳⢶⣄     ⡇ ⢰⠁   ⡆
              ⠈⠿⣦⢆⣿⡿⣤⣹⡟⣾⡆ ⢀⣠⢴⠁⢠⠃   ⣠⠃
               ⢰⠁⠼⢯⣟⣿⣧⣿⣻⡿⣟⠗⠲⡆⡸⠳⠤⠖⠺⠖⠁
             ⢄⠋⣉⢒⡒⣐⠛⠻⠉⠐  ⢵⣦⣤⣉⣆
             ⡔⠑⢄        ⢀⣈⠝⠻⣿⣿⣿⡶
        ⠶⠖⠦⠖⠼⡄⡦⠢⡍⢦⠰⢺⠐⢂⢴⠎⣬⡀⠔⠂⢹⠈⠙⣥
      '';
    };
    smear-cursor.enable = true;
  };
}
