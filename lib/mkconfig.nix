{ inputs, ... }:
host:
{
  nixos_install_version,
  system_architecture,

  ## Required
  users,

  ## Optional
  ecosystems ? [ ],
  extra_args ? { },
  extra_modules ? [ ],
}:
let
  inherit (inputs.nixpkgs.lib)
    concatMap
    concatStringsSep
    nixosSystem
    optionals
    ;

  is_server_system = ecosystems == [ ];
  base_args = {
    inherit
      nixos_install_version
      system_architecture
      inputs
      ;
  };
  base_modules = [
    ./common.nix
    { common.enable = true; }
    ../host/${host}
    ./nixosconfigusers.nix
  ];
  user_configurations = concatMap (
    user:
    let
      user_configuration_file = ../user/${user};
      user_home_manager_configuration_file = user_configuration_file + /home-manager;
    in
    [ user_configuration_file ]
    ++ optionals (!is_server_system && builtins.pathExists user_home_manager_configuration_file) [
      user_home_manager_configuration_file
    ]
  ) users;
  desktop_system_modules = optionals (!is_server_system) [
    ../modules/desktop
    {
      desktop = {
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
    niri = [
      inputs.noctalia.nixosModules.default
      ../ecosystem/niri
    ];
    plasma = [ ../ecosystem/plasma ];
    sway = [ ../ecosystem/sway ];
  };
  selected_ecosystem_modules = concatMap (name: ecosystem_modules.${name} or [ ]) ecosystems;
in
nixosSystem {
  specialArgs = base_args // extra_args;
  modules = [
    {
      system.nixos.label = "${
        if is_server_system then "server" else concatStringsSep "-" ecosystems
      }-${nixos_install_version}";
    }
  ]
  ++ base_modules
  ++ user_configurations
  ++ desktop_system_modules
  ++ selected_ecosystem_modules
  ++ extra_modules;
}
