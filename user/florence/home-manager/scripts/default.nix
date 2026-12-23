{
  programs = {
    bash.initExtra = ''
      ${builtins.readFile ./rollout.bash}
    '';
    fish.interactiveShellInit = ''
      ${builtins.readFile ./rollout.fish}
    '';
  };
}
