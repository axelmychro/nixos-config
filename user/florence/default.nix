{
  inputs,
  pkgs,
  user,
  ...
}:
{
  _module.args.user = {
    full_name = "Axel";
    name = "florence";
    home_dir = "/home/${user.name}";
    email = "axelmychro@gmail.com";
  };
  system.activationScripts.face.text = ''
    USER_ICON_DIR=/var/lib/AccountsService/icons
    mkdir -p "$USER_ICON_DIR"
    rm -fr "$USER_ICON_DIR/${user.name}"
    ln -sfn "${inputs.assets}/icons/thelema.png" "$USER_ICON_DIR/${user.name}"
  '';
  users.users.${user.name} = {
    isNormalUser = true;

    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "docker"
      "libvirtd"
    ];
    linger = true;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG6PBGNhpPnKvAjl2k0oZeY732xawJPcRM/G4yjc+vgR axelmychro@prts"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA3t0YR5cFGKfTOpWZ9MJDf8Av+LstI6A+J+mLbm7lpK axelmychro@prts-web"
    ];
  };

  services = {
    postgresql = {
      ensureUsers = [
        {
          inherit (user) name;
          ensureClauses = {
            login = true;
            superuser = true;
          };
          ensureDBOwnership = false;
        }
      ];
      # This option creates a db with the name same as user.
      #ensureDatabases = [ user.name ];
    };
    pgadmin = {
      initialEmail = user.email;
      initialPasswordFile = "/var/lib/secrets/pgadmin_password";
    };
  };
}
