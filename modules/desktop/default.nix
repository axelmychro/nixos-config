{ pkgs, ... }: {
  imports = [
    ## Hardware
    ./audio.nix
    ./bluetooth.nix
    ./power-management.nix
    ./binary-compatibility.nix

    ## Not hardware
    ./display-manager.nix
    ./games.nix
    ./multimedia.nix
    ./sql.nix
  ];
  environment.systemPackages = with pkgs; [
    btop
    fd
    gdu
    ripgrep
    tree
    wget

    ## Archives
    zip
    unzip
    rar
    unrar
    p7zip
  ];
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-gnome3;
  };
  xdg.portal = {
    enable = true;
    wlr.enable = true;
  };
}
