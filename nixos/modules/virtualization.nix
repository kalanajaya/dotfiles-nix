{pkgs, ...}: {
  # Docker Daemon
  virtualisation.docker.enable = true;

  # Virt-Manager / Libvirtd (QEMU & KVM)
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = false;
      swtpm.enable = true; # Required for Windows 11 TPM emulation
      vhostUserPackages = [pkgs.virtiofsd];
    };
  };
  programs.virt-manager.enable = true;

  # Waydroid (Android Container)
  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };
  networking.firewall.trustedInterfaces = ["waydroid0"];

  # Kernel modules and special mounts required for Waydroid
  boot.kernelModules = ["binder_linux" "fuse"];
  boot.specialFileSystems."/dev/binderfs" = {
    device = "binder";
    fsType = "binder";
  };
}

