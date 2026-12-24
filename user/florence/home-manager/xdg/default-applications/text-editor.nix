{ config, pkgs, ... }:
let
  text_editors = {
    neovim = {
      command = "nvim";
      entry = "nvim.desktop";
      package = pkgs.neovim;
    };
    vscode = {
      command = "code";
      entry = "code.desktop";
      package = pkgs.vscode;
    };
    zed = {
      command = "zeditor";
      entry = "dev.zed.Zed.desktop";
      package = pkgs.zed-editor;
    };
  };
  default_text_editor = text_editors.${config.default_applications.text_editor.program};
in
{
  config = {
    default_applications = {
      text_editor.command = default_text_editor.command;
      text_editor.entry = default_text_editor.entry;
    };
    home.packages = [ default_text_editor.package ];
    programs.zed-editor.enable = config.default_applications.text_editor.program == "zed";
  };
}
