{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.virtual_machines = {
    enable = lib.mkEnableOption "Enable virtual machines base support.";
    vmware.enable = lib.mkEnableOption "Enable VMware host.";
    # NOTE: Make sure your user is in the group "libvirtd" to use.
    virt-manager.enable = lib.mkEnableOption "Enable Virtual Machine Manager and libvirtd.";
  };

  config =
    let
      vm_module = config.modules.virtual_machines;
    in
    lib.mkMerge [
      { virtualisation.vmware.host.enable = vm_module.vmware.enable || vm_module.enable; }
      (lib.mkIf (vm_module.virt-manager.enable || vm_module.enable) {
        virtualisation.libvirtd = {
          enable = true;
          qemu.vhostUserPackages = [ pkgs.virtiofsd ];
        };
        environment.systemPackages = [ pkgs.dnsmasq ];
        networking.firewall.trustedInterfaces = [ "virbr0" ];
        programs.virt-manager.enable = true;
      })
    ];
}
