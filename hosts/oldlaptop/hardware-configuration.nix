# ┌─────────────────────────────────────────────────────────────────────────┐
# │ PLACEHOLDER — not real hardware.                                          │
# └─────────────────────────────────────────────────────────────────────────┘
# Replace this entire file with the one generated ON the laptop during install:
#
#   nixos-generate-config --root /mnt
#       → writes /mnt/etc/nixos/hardware-configuration.nix
#
# or, on an already-running machine:
#
#   nixos-generate-config --show-hardware-config > hardware-configuration.nix
#
# Until then this stub has NO fileSystems and NO boot kernel modules, so
# `nixos-rebuild`/building system.build.toplevel WILL fail. That's expected —
# the file only exists so the flake's structure is in place before the laptop
# is provisioned. Stage it in git (flakes ignore untracked files).
{ ... }:
{
  # The real file will define, roughly:
  #   boot.initrd.availableKernelModules = [ ... ];
  #   boot.kernelModules = [ ... ];
  #   fileSystems."/"     = { device = "/dev/disk/by-uuid/..."; fsType = "ext4"; };
  #   fileSystems."/boot" = { device = "/dev/disk/by-uuid/..."; fsType = "vfat"; };
  #   swapDevices = [ ... ];
}
