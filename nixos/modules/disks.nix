{...}: {
  # File System Mounts for Windows Interoperability
  fileSystems."/mnt/Windows" = {
    device = "/dev/disk/by-uuid/1C7259027258E1D6";
    fsType = "ntfs-3g";
    options = ["rw" "uid=1000" "gid=100" "dmask=007" "fmask=117" "nofail"];
  };

  fileSystems."/boot/windows-efi" = {
    device = "/dev/disk/by-uuid/1657-6A83";
    fsType = "vfat";
    options = ["fmask=0077" "dmask=0077" "allow_utime=0"];
  };
}

