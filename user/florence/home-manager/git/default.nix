{ user, ... }: {
  programs.git = {
    enable = true;
    settings = {
      user = {
        inherit (user) email;
        name = user.full_name;
      };
      # NOTE:: Codeberg is advanced enough to accept ssh signatures, GitHub is not, so use gpg.
      commit.gpgSign = true;
    };
  };
}
