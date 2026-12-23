{
  programs = {
    bash.interactiveShellInit = ''
      ${builtins.readFile ./conserve-battery.sh}
    '';
    fish.interactiveShellInit = ''
      ${builtins.readFile ./conserve-battery.sh}
    '';
  };
}
