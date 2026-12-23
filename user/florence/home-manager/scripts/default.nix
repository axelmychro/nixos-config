{
  programs = {
    bash.initExtra = ''
      ${builtins.readFile ./rollout.sh}
    '';
    fish.interactiveShellInit = ''
      ${builtins.readFile ./rollout.fish}
    '';
  };
}
