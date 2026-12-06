# PLACEHOLDER so the config evaluates before the install.
# Overwritten during install with `nixos-generate-config --show-hardware-config` (see README).
{
  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
  fileSystems."/boot" = {
    device = "/dev/disk/by-label/boot";
    fsType = "vfat";
  };
}
