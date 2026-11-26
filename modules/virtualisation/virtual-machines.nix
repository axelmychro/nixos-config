{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.modules.virtualMachines.enable {
    virtualisation = {
      vmware.host.enable = true;
      libvirtd = {
        enable = true;
        qemu.vhostUserPackages = [ pkgs.virtiofsd ];
      };
    };
    environment.systemPackages = [ pkgs.dnsmasq ];
    networking.firewall.trustedInterfaces = [ "virbr0" ];
    programs.virt-manager.enable = true;
  };
  options.modules.virtualMachines.enable = lib.mkEnableOption "Enable the virtual machines module.";
}
