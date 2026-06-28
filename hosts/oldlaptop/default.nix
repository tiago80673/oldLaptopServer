{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../profiles/base.nix
    ../../profiles/homelab.nix
  ];

  networking.hostName = "oldlaptop";

  # Set in a module instead of passing `system` to nixosSystem, so the host
  # owns its own platform. (verified: nixpkgs.hostPlatform)
  nixpkgs.hostPlatform = "x86_64-linux";

  # Bootloader — legacy BIOS (this laptop boots in BIOS/MBR mode), so GRUB is
  # installed to the raw disk, not a partition.
  # ⚠️ CONFIRM the disk during install with `lsblk` and set this to the whole
  # disk (e.g. /dev/sda or /dev/nvme0n1) — NOT a partition like /dev/sda1.
  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
    efiSupport = false;
  };

  # Do NOT bump after install — see the option's docs. Matches the 26.05 pin.
  system.stateVersion = "26.05";
}
