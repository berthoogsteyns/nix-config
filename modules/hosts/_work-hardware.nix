# From `nixos-generate-config --show-hardware-config` on the work laptop (2026-12-06), plus the swap LUKS entry and
# resume device the generator leaves out (README). Regenerate it if the disks change.
{
  config,
  lib,
  modulesPath,
  ...
}:
{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "thunderbolt"
    "uas"
    "sd_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/mapper/luks-7866f336-ffcb-4922-9757-a37e031d5b0e";
    fsType = "ext4";
  };

  boot.initrd.luks.devices."luks-7866f336-ffcb-4922-9757-a37e031d5b0e".device =
    "/dev/disk/by-uuid/7866f336-ffcb-4922-9757-a37e031d5b0e";

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/31F5-4955";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  # unlocked with the root passphrase (systemd caches it), not a key file in the initrd
  boot.initrd.luks.devices."luks-272c36d2-2ceb-4c89-825c-fc25a2ad5e94".device =
    "/dev/disk/by-uuid/272c36d2-2ceb-4c89-825c-fc25a2ad5e94";

  swapDevices = [ { device = "/dev/mapper/luks-272c36d2-2ceb-4c89-825c-fc25a2ad5e94"; } ];
  boot.resumeDevice = "/dev/mapper/luks-272c36d2-2ceb-4c89-825c-fc25a2ad5e94";

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
