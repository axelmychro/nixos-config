{
  description = ''
    A rolling release flake for my workstation.
    Like a phoenix, cry and rise up from the ash!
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
    in
    {
      apps.${system_architecture} =
        let
          refresh-git = ''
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
              ${refresh-git}
              nixos-rebuild --sudo boot --install-bootloader --flake .#$HOSTNAME
            '';
            check = ''
              ${refresh-git}
              nixos-rebuild --sudo dry-run --install-bootloader --flake .#$HOSTNAME
            '';
            run = ''
              ${refresh-git}
              nixos-rebuild --sudo switch --install-bootloader --flake .#$HOSTNAME
            '';
            update-flake = ''
              nix flake update
              ${refresh-git}
            '';
            clean = ''
              sudo nix-collect-garbage --delete-old
              sudo nix store optimise
            '';
            upgrade-nixpkgs = ''
              nix-channel --update
              ${refresh-git}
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
            ecosystems = [
              # WARNING: KDE and Cosmic have a few issues if enabled together!

              #"cosmic"
              #"gnome"
              #"hypr"
              #"kde"
              #"niri"
              "sway"
            ];
            theme = "rose-pine-dawn";
            extra_modules = [
              {
                nixpkgs.overlays = [ inputs.rust-overlay.overlays.default ];
                modules = {
                  graphics = {
                    enable = true;
                    intel.enable = true;
                    nvidia = {
                      enable = true;
                      enable_cuda = false;
                    };
                  };
                  docker.enable = false;
                  podman.enable = true;
                  virtual_machines.enable = false;
                };
                common = {
                  audio.enable = true;
                  bluetooth.enable = true;
                  power_management.enable = true;

                  display_manager = "tuigreet";
                  binary_compatibility.enable = true;
                  development = {
                    enable = true;
                    ai = {
                      enable = true;
                      localhost.enable = false;
                    };
                    sql.enable = false;
                    qt.enable = false;
                  };
                  games.enable = true;
                  graphics.enable = true;
                  gstreamer.enable = false;
                  internet.enable = true;
                  multimedia.enable = true;
                  office.enable = true;
                  terminal.enable = true;
                  utilities.enable = true;
                };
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
