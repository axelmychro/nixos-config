{
  programs = {
    bash.interactiveShellInit = ''
      ${builtins.readFile ./conserve-battery.bash}
    '';
    fish.interactiveShellInit = ''
      ${builtins.readFile ./conserve-battery.fish}
    '';
  };
}
