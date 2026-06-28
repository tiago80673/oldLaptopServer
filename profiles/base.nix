# Shared base profile — imported by every host (oldlaptop now, vps later).
{ pkgs, ... }:
{
  # ── Nix daemon ────────────────────────────────────────────────────────────
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true; # hard-link identical store files (verified)
  };
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  # ── Locale / time ─────────────────────────────────────────────────────────
  time.timeZone = "Europe/Lisbon";
  i18n.defaultLocale = "en_US.UTF-8";

  # ── User ──────────────────────────────────────────────────────────────────
  users.users.tiagoc = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCwKiB7/wq4c//thuJTz7WxRj2QbRPdJsT/Y1tbuhf/+noHTlsA0OBW9YhHz5XGVvIWs+PvnzciuvMtd5KJuO+UrQcEpYuBPXRBaRrOSHqoM5U4RrirxztSU45JRJpK8VhkXTEAsiOPnNxZEW0C8UgOfRRljYpCyHPkFHKHy7H6CXP5oaj22gVg6Vds38O0FvP5Qzptb23/g8MJxv7O00xI5GQEjx6Px3IXnBQ8w2m8U07SJdkOagsVgaM4LkROjs47tVRccq9XZR/CwoZRvipQQD00D84SnjS8/v0kOQYPOXYvF+OfOI/6fvcpj12Rzd9SnM5jan6JfflfJ2LTG6TvkbwgEA5FhM4hpYn+NXBtZ5JudTa4Q+42MFetJk0MS5fKGlWD2jU5ABpo81YNma3Y2gmCu9hANbbI6x9+CvfLLPamOGNAyqy3m/bwoajQq4uAidtnD46QVhjr7zRKx0EUB5YVidS22yh9Wu0qxhp0I8ppJGz8IoEKKi2PjadYZ0U+xrMFJRSCBol9gTV8EVwCv5FYgGI2jnuAXGaroLX6zAkHArY9q9IgBE6T2mNl0rfJbj2c/9Ywm/6SN8GGtBT7M4Y/J4Ab5j4gT8b46Qw6IkYQMR8m1VK269bfb8pWD0PzZExk0UkQgKVPEpxaGT+k8yC8FyEcVVtiMK6IO4aaAw== trrncx@gmail.com"
    ];
  };

  # ── SSH (key-only) ────────────────────────────────────────────────────────
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false; # verified
      KbdInteractiveAuthentication = false; # verified
      PermitRootLogin = "no"; # verified (enum incl. "no")
    };
  };

  # ── Networking ────────────────────────────────────────────────────────────
  networking.networkmanager.enable = true;
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 ];
  };

  # ── Base packages ─────────────────────────────────────────────────────────
  environment.systemPackages = with pkgs; [
    git
    vim
    htop
    # secrets tooling (sops-nix planned) — all verified attrs
    sops
    age
    ssh-to-age
  ];
}
