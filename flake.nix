{
  description = ''
    A rolling release flake for my workstation.
    Like a phoe-nix, cry and rise up from the ash!
  '';

  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://cache.nixos-cuda.org"
      "https://ezkea.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
      "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI="
    ];
  };

  inputs = {
    git-hooks.url = "github:cachix/git-hooks.nix";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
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
    silentSDDM.url = "github:axelmychro/SilentSDDM/axelmychro/amiya";

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim.url = "github:nix-community/nixvim/nixos-26.11";
    nixcord.url = "github:4evy/nixcord";
    aagl.url = "github:ezKEa/aagl-gtk-on-nix/release-26.11";
  };

  outputs =
    { self, ... }@inputs:
    let
      system_architecture = "x86_64-linux";
      pkgs = inputs.nixpkgs.legacyPackages.${system_architecture};
      mkConfig = import ./lib/mkconfig.nix { inherit inputs; };

      # Modules
      graphics = ./modules/graphics;
      virtual_machines = ./modules/virtualisation/virtual-machines.nix;
    in
    {
      apps.${system_architecture} =
        let
          refreshGit = ''
            git reset
            git add --all
          '';
        in
        builtins.mapAttrs
          (name: script: {
            program = "${pkgs.writeShellScriptBin name script}/bin/${name}";
            type = "app";
          })
          {
            build = ''
              ${refreshGit}
              nixos-rebuild --sudo boot --flake .#$HOSTNAME
            '';
            check = ''
              ${refreshGit}
              nixos-rebuild --sudo dry-run --flake .#$HOSTNAME
            '';
            run = ''
              ${refreshGit}
              nixos-rebuild --sudo switch --flake .#$HOSTNAME
            '';
            update-flake = ''
              nix flake update
              ${refreshGit}
            '';
            clean = ''
              sudo nix-collect-garbage --delete-old
              sudo nix store optimise
            '';
            upgrade-nixpkgs = ''
              nix-channel --update
              nixos-rebuild --sudo switch --upgrade --flake .#$HOSTNAME
              ${refreshGit}
            '';
            news = ''
              curl -Ls https://nixos.org/blog/announcements \
              	| pup 'h1, h2 text{}' \
              	| rg -v '^(Footer|Blog / Announcements)$' \
              	| tail
            '';
            default = "nix run .#run";
          };
      checks.${system_architecture}.pre-commit-check = inputs.git-hooks.lib.${system_architecture}.run {
        hooks = {
          deadnix = {
            enable = true;
            files = "\\.nix$";
          };
          nixfmt = {
            enable = true;
            files = "\\.nix$";
          };
          statix = {
            enable = true;
            files = "\\.nix$";
          };
        };
        src = ./.;
      };
      devShells.${system_architecture}.default =
        let
          inherit (self.checks.${system_architecture}.pre-commit-check) shellHook enabledPackages;
        in
        pkgs.mkShell {
          inherit shellHook;
          buildInputs = enabledPackages;
        };
      formatter =
        let
          config = self.checks.${system_architecture}.pre-commit-check.config;
          inherit (config) package configFile;
          script = "${pkgs.lib.getExe package} run --all-files --config ${configFile}";
        in
        pkgs.writeShellScriptBin "pre-commit-run" script;

      #
      # NixOS Configurations
      #
      nixosConfigurations = {
        prts =
          let
            nixos_install_version = "26.05";
          in
          mkConfig "prts" {
            inherit nixos_install_version system_architecture;
            ecosystem = [
              # WARNING: KDE and Cosmic have a few issues if enabled together!

              "cosmic"
              #"gnome"
              #"hypr"
              #"kde"
              #"niri"
              "sway"
            ];
            theme = "rose-pine-dawn";
            extraModules = [
              { nixpkgs.overlays = [ inputs.rust-overlay.overlays.default ]; }
              graphics
              virtual_machines
              ./modules/index.nix
              {
                modules = {
                  graphics = {
                    enable = true;
                    intel.enable = true;
                    nvidia = {
                      enable = true;
                      enable_cuda = false;
                    };
                  };
                  docker.enable = true;
                  podman.enable = true;
                  virtual_machines.enable = false;
                };
              }
            ];
            users = [
              "florence"
              "priestess"
            ];
          };
        prts-web = mkConfig "prts-web" {
          users = [ "axelmychro" ];
        };
        pts-skia = mkConfig "pts-skia" {
          ecosystem = "cosmic";
          users = [
            "axelmychro"
            "priestess"
          ];
        };
      };
    };
}
