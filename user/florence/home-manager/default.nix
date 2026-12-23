{
  assets,
  config,
  inputs,
  pkgs,
  theme,
  user,
  wallpaper-file,
  ...
}:
{
  users.users.${user.name} = {
    shell = pkgs.bash;
    extraGroups = [
      "video"
      "render"
      "docker"
      "libvirtd"
    ];
    packages = with pkgs; [
      tealdeer
      eza
      fd
      ripgrep
      trash-cli
      constrict
      obsidian
      freetube
      rstfmt

      r2modman
      gale
    ];
  };
  home-manager = {
    extraSpecialArgs = {
      inherit
        assets
        inputs
        theme
        user
        wallpaper-file
        ;
      nixpkgs_options = {
        cosmic_enabled = config.services.desktopManager.cosmic.enable;
        hyprland = {
          is_enabled = config.programs.hyprland.enable;
          uwsm.is_enabled = config.programs.hyprland.withUWSM;
        };
      };
    };

    users.${user.name} = {
      home = {
        homeDirectory = user.home_dir;
        sessionVariables.EDITOR = "nvim";

        # NOTE: This is hardcoded because I like dawn pointer cursor.
        pointerCursor = {
          enable = true;
          package = pkgs.rose-pine-cursor;
          name = "BreezeX-RosePineDawn-Linux";
          size = 32;
        };
      };
      imports = [
        ## Modules
        ./config
        ./pkgs
        ./xdg

        ## Foundational
        ./stylix
        ./plasma-manager
        ./nixvim
        ./noctalia

        ## Supplementary
        ./cava
        ./cmus
        ./direnv
        ./editorconfig
        ./fastfetch
        ./fish
        ./glow
        ./hyfetch
        ./hypr
        ./kitty
        ./konsole
        ./nixcord
        ./oh-my-posh
        ./tmux
        ./yazi
        ./zed
        ./zoxide
      ];
      defaultApplications = {
        webBrowser.program = "brave-browser";
        fileManager.program = "cosmic-files";
        mailClient.program = "thunderbird";
        audioPlayer.program = "amberol";
        videoPlayer.program = "haruna";
        imageViewer.program = "loupe";
        calendar.program = "thunderbird";
        terminalEmulator.program = "foot";
        textEditor.program = "zed";
      };
      shells.commands_aliases =
        let
          eza_flags = "--long --git";
        in
        {
          agc = "agy --continue";
          occ = "opencode --continue";

          cfetch = "fastfetch --config ~/.config/fastfetch/cconf.json";
          clip = "wl-copy";
          clip-clear = "wl-copy --clear";
          del = "trash";

          gdl = "gallery-dl";
          sdl = "spotdl";
          ydl = "yt-dlp";

          l = "eza ${eza_flags} --almost-all --group-directories-first";
          ll = "eza ${eza_flags}";
          lm = "eza ${eza_flags} --almost-all --sort=modified";

          lg = "lazygit";
          t = "tmux attach 2>/dev/null || tmux";

          sanitise = "exiftool -All= -overwrite_original";

          # NOTE: Yazi already has a `y` alias.
        };
    };
  };
}
