{
  lib,
  pkgs,
  nixos_install_version,
  ...
}:
{
  # Common System Configuration

  imports = [ ./sql ];

  common.sql = {
    enable = lib.mkDefault true;
    postgres.enable = lib.mkDefault false;
  };

  ## Main

  system.stateVersion = lib.mkDefault nixos_install_version;
  boot.kernelPackages = lib.mkDefault pkgs.linuxKernel.packages.linux_6_18;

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
  nixpkgs.config.allowUnfree = lib.mkForce true;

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
  services = {
    pipewire.enable = false;
    openssh = {
      enable = false;
      openFirewall = true;
      settings = {
        AllowUsers = [ ];
        KbdInteractiveAuthentication = false;
        MaxAuthTries = 3;
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };
  };

  ## Programs

  programs = {
    bash.enable = lib.mkDefault true;
    fish.enable = lib.mkDefault true;
    zsh.enable = lib.mkDefault true;
    git = {
      enable = lib.mkDefault true;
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
      enable = lib.mkDefault true;
      defaultEditor = lib.mkDefault true;
    };
  };
  environment.shellAliases = {
    ".." = "cd ..";
    "..." = "cd ../..";
    c = "cd";
    e = "$EDITOR";
    g = "git";
    l = "ls -Ahl";
    lm = "ls -Ahlt";
    md = "mkdir -p";
    nc = "cd ~/nixos-config";
    nsh = "nix-shell";
    s = "sudo";
    sue = "sudoedit";
    x = "sync; clear; exec $SHELL";
  };
}
