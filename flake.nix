{
  description = ''
    A rolling release flake for my workstation.
    Like a phoenix, cry and rise up from the ash!
  '';

  nixConfig = {
    extra-substituters = [
      "https://cache.lantian.pub/lantian"
      "https://noctalia.cachix.org"
      "https://cache.nixos-cuda.org"
      "https://ezkea.cachix.org"
    ];
    extra-trusted-public-keys = [
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
      "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI="
    ];
  };

  inputs = {
    devel.url = "github:axelmychro/devel";
    assets = {
      url = "github:axelmychro/assets";
      flake = false;
    };

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel";
    akgrub.url = "github:axelmychro/akgrub/nixos-26.11";
    akdm.url = "github:axelmychro/AKDM/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix.url = "github:nix-community/stylix/release-26.11";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    nixvim.url = "github:nix-community/nixvim/nixos-26.11";
    nixcord.url = "github:4evy/nixcord";
    aagl.url = "github:ezKEa/aagl-gtk-on-nix/release-26.11";
  };

  outputs =
    { self, ... }@inputs:
    let
      dev = inputs.devel.lib.mkDevel {
        src = self;
        extra_hooks = {
          prettier.enable = true;
          stylua.enable = true;
        };
      };
      system_architecture = "x86_64-linux";
      mkConfig = import ./lib/mkconfig.nix { inherit inputs; };
    in
    {
      inherit (dev) checks formatter devShells;

      nixosConfigurations = {
        prts =
          let
            nixos_install_version = "26.05";
          in
          mkConfig "prts" {
            inherit nixos_install_version system_architecture;

            ecosystems = [
              # WARNING: Multiple enabled desktop environments may introduce issues.

              ## DEs
              "cosmic"
              "gnome"
              "plasma"

              ## WMs
              "hypr"
              "niri"
              "sway"
            ];
            extra_modules = [
              {
                nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];

                graphics = {
                  enable = true;

                  intel = {
                    enable = true;
                    enable_utils = false;
                  };
                  nvidia = {
                    enable = true;
                    enable_cuda = false;
                    enable_utils = false;
                  };
                };
                modules = {
                  docker.enable = true;
                  podman.enable = false;
                  virtual_machines.enable = false;
                };
                desktop.display_manager = "sdm";
              }
            ];
            users = [
              "florence"
              "priestess"
            ];
          };
      };
    };
}
