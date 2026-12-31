{ lib, pkgs, ... }: {
  imports = [ ./rollout ];
  programs.rollout.enable = lib.mkDefault true;
  home.packages = with pkgs; [
    ## General
    flatpak
    telegram-desktop
    localsend
    zoom-us
    anki
    calcurse
    constrict
    freetube
    gnome-clocks
    peazip

    ### CLI
    eza
    tealdeer
    trash-cli
    jq
    pup
    wiremix
    fastfetch

    ## AI
    aichat

    ### Code
    opencode
    crush
    claude-code
    codex
    antigravity-ide
    antigravity-cli

    ### Generative
    # BUG: I'd rather open upscayl through the terminal.
    upscayl
    video2x

    ## Devel
    gcc
    just
    lua
    python3
    uv

    ### Runtime & Package Managers
    nodejs
    pnpm
    bun

    ### IDE
    vscodium
    postman

    ### Etc.
    k9s
    swi-prolog

    ## Internet
    librewolf
    tor-browser
    proton-vpn
    qbittorrent

    ## Media
    mediainfo
    mprisence
    audacity
    eartag
    easyeffects
    #haruna
    kdePackages.kdenlive

    ### Image
    imagemagick
    gradia
    loupe
    snapshot

    ### Download
    gallery-dl
    spotdl
    yt-dlp

    ### Create
    aseprite
    blender
    gimp
    inkscape
    krita
    unityhub

    ## Auth
    ente-auth
    #bitwarden-desktop # pretty sure the browser extension of Bitwarden is enough.

    ## Wayland
    cliphist
    wl-clipboard # useful `wl-copy` and `wl-paste` commands
    mpvpaper
    wvkbd

    ## Documents
    libreoffice
    zathura
    pandoc
    obsidian
    mousepad # text editor

    ### Markdown
    glow
    leaf-markdown-viewer

    ### reStructuredText
    rstfmt

    ## Games
    heroic
    osu-lazer-bin
    prismlauncher
    r2modman
    gale

    ## System Information
    dmidecode
    gparted

    ## OSINT
    file
    age
    exiftool
    steghide
    stegseek
    zsteg
    sherlock
    maigret
  ];
}
