{ user, ... }: {
  programs.git = {
    enable = true;
    settings.user = {
      inherit (user) email;
      name = user.full_name;
    };
  };
}
