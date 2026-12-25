{ inputs, ... }:
host:
{
  nixos_install_version,
  system_architecture,
  assets ? ../assets,

  ## Required
  users,

  ## Optional
  ecosystems ? [ ],
  extra_args ? { },
  extra_modules ? [ ],
  theme ? "rose-pine",
}:
let
  inherit (inputs.nixpkgs) lib;

  is_server_system = ecosystems == [ ];

  wallpaper_files = {
    rose-pine = "wallpaper-rose_pine-text.jpg";
    rose-pine-dawn = "/wallpaper-rose_pine-phoenix_reffaella.png";
  };
  wallpaper_file_name =
    wallpaper_files.${theme} or (throw ''
      Unknown theme "${theme}".
      Available themes: ${
        lib.concatStringsSep "\n" (lib.mapAttrsToList (name: _: "  - ${name}") wallpaper_files)
      }
    '');
  wallpaper-file = "${assets}/${wallpaper_file_name}";

  default_args = {
    inherit
      nixos_install_version
      system_architecture
      assets
      theme
      wallpaper-file
      inputs
      ;
  };
  base_modules = [
    ../common
    ../host/${host}
    ./nixosconfigusers.nix
  ];
  user_configurations = lib.concatMap (
    user:
    let
      user_configuration_file = ../user/${user};
      user_home_manager_configuration_file = user_configuration_file + /home-manager;
    in
    [ user_configuration_file ]
    ++ lib.optionals (!is_server_system && builtins.pathExists user_home_manager_configuration_file) [
      user_home_manager_configuration_file
    ]
  ) users;
  desktop_system_modules = lib.optionals (!is_server_system) [
    ../common/desktop
    {
      common = {
        audio.enable = true;
        bluetooth.enable = true;
        power_management.enable = true;

        ## Not hardware
        binary_compatibility.enable = true;
        games.enable = true;
        multimedia.enable = true;
      };
    }
    inputs.home-manager.nixosModules.default
    ../modules/home-manager
    ../modules/graphics
    ../modules/virtualisation
    ../modules/aagl
  ];
  ecosystem_modules = {
    cosmic = [ ../ecosystem/cosmic ];
    gnome = [ ../ecosystem/gnome ];
    hypr = [ ../ecosystem/hypr ];
    kde = [ ../ecosystem/kde ];
    niri = [
      inputs.noctalia.nixosModules.default
      ../ecosystem/niri
    ];
    sway = [ ../ecosystem/sway ];
  };
  selected_ecosystem_modules = lib.concatMap (name: ecosystem_modules.${name} or [ ]) ecosystems;
in
lib.nixosSystem {
  specialArgs = default_args // extra_args;
  modules = [
    {
      system.nixos.label = "${
        if is_server_system then "server" else lib.concatStringsSep "-" ecosystems
      }-${nixos_install_version}";
    }
  ]
  ++ base_modules
  ++ user_configurations
  ++ desktop_system_modules
  ++ selected_ecosystem_modules
  ++ extra_modules;
}
