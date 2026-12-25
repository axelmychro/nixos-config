{ lib, pkgs, ... }:
let
  inherit (lib) mkDefault;
in
{
  # Common System Configuration

  ## Main

  boot.kernelPackages = mkDefault pkgs.linuxKernel.packages.linux_6_18;

  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-old";
    };
    settings = {
      warn-dirty = false;
      # NOTE: No need for `sudo nix store optimise` if you got this!
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };
  nixpkgs.config.allowUnfree = true;

  ## Network

  networking = {
    firewall = {
      # NOTE: Disable and don't check for most VPNs to work.
      #       Enabled by default.
      checkReversePath = false;
      enable = false;
    };
    hosts = {
      "192.168.1.11" = [ "prts" ];
      "192.168.122.185" = [ "prts-web" ];
    };
    nameservers = [
      # NextDNS
      "45.90.28.28"
      "45.90.30.28"

      # Cloudflare
      #"1.1.1.1"
      #"1.0.0.1"
    ];
    networkmanager = {
      enable = true;
      dns = "none";
    };
  };
  services.openssh = {
    enable = mkDefault false;
    openFirewall = true;
    settings = {
      AllowUsers = [ ];
      KbdInteractiveAuthentication = false;
      MaxAuthTries = 3;
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  ## Programs

  programs = {
    bash.enable = mkDefault true;
    fish.enable = mkDefault true;
    zsh.enable = mkDefault true;
    git = {
      enable = mkDefault true;
      config = {
        alias = {
          co = "checkout";
          f = "fetch";
          l = "log --oneline";
          ph = "push";
          fh = "fetch";
          pl = "pull";
          r = "remote -v";
          s = "status";
        };
        init.defaultBranch = "main";
        pull.rebase = true;
      };
    };
    vim = {
      enable = mkDefault true;
      defaultEditor = mkDefault true;
    };
  };
}
