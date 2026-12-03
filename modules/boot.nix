{ ... }:

{
  boot.loader.systemd-boot.enable = false;

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
  };

  boot.loader.efi.canTouchEfiVariables = true;

  # Keep your other boot settings here, if needed:
  # boot.blacklistedKernelModules = [ "nouveau" ];
  # boot.resumeDevice = "/dev/disk/by-uuid/...";
  boot.blacklistedKernelModules = [ "nouveau" ];
  boot.resumeDevice = "/dev/disk/by-uuid/191f2dad-5aed-4748-933d-5a14509d3428";
}
