{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  options.common.development.ai.localhost.enable = mkEnableOption "Host local LLM.";
  config = mkIf config.common.development.ai.localhost.enable {
    services.ollama = {
      enable = true;
      package =
        if builtins.elem "nvidia" config.services.xserver.videoDrivers then
          pkgs.ollama-cuda
        else if builtins.elem "amdgpu" config.services.xserver.videoDrivers then
          pkgs.ollama-rocm
        else
          pkgs.ollama;
      port = 11434;
    };
  };
}
