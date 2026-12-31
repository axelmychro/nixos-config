{ config, lib, ... }:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  # Common System Configuration
  options.common.enable = mkEnableOption "common system configuration";

  config = mkIf config.common.enable {
    ## Main

    boot.loader = {
      efi.canTouchEfiVariables = true;
      grub.efiSupport = true;
    };

    nix = {
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-old";
      };
      settings = {
        trusted-users = [ "@wheel" ];
        warn-dirty = false; # Suppress annoying log.
        auto-optimise-store = true; # No need for `sudo nix store optimise` if you got this!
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

    ## Programs

    programs = {
      bash.enable = true;
      fish.enable = true;
      zsh.enable = true;
      git = {
        enable = true;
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
        enable = true;
        defaultEditor = true;
      };
    };
  };
}
