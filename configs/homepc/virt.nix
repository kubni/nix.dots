{ pkgs, ...}:

{
  virtualisation = {
    libvirtd = {
      enable = false;
      qemu = {
        package = pkgs.qemu_kvm;
        runAsRoot = true;
        swtpm.enable = false;
      };
    };
    spiceUSBRedirection.enable = true;
  };

}


