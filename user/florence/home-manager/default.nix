{
  assets,
  inputs,
  pkgs,
  user,
  ...
}:
{
  home-manager = {
    extraSpecialArgs = { inherit assets inputs user; };

    users.${user.name} = {
      home = {
        homeDirectory = user.home_dir;
        sessionVariables.EDITOR = "nvim";

        # NOTE: This is hardcoded because I like dawn pointer cursor.
        pointerCursor = {
          enable = true;
          package = pkgs.rose-pine-cursor;
          name = "BreezeX-RosePineDawn-Linux";
          size = 48;
        };
      };
      imports = [
        ./config
        ./pkgs
      ];
      default_applications = {
        web_browser.program = "brave";
        file_manager.program = "cosmic-files";
        mail_client.program = "thunderbird";
        audio_player.program = "amberol";
        video_player.program = "haruna";
        image_viewer.program = "loupe";
        calendar.program = "thunderbird";
        terminal_emulator.program = "kitty";
        text_editor.program = "zed";
      };
      shells.commands_aliases = {
        e = "$EDITOR";
        l = "eza -Al";
        tmux-end = "tmux kill-server";

        agc = "agy --continue";
        crc = "crush --continue";
        occ = "opencode --continue";

        cfetch = "fastfetch --config ~/.config/fastfetch/cconf.json";
        clip = "wl-copy";
        clip-clear = "wl-copy --clear";
        del = "trash";

        gdl = "gallery-dl";
        sdl = "spotdl";
        ydl = "yt-dlp";

        sanitise = "exiftool -All= -overwrite_original";
        sanitise-all = "fd -x exiftool -All= -overwrite_original {}";

        # NOTE: Yazi already has a `y` alias.
      };
    };
  };
}
