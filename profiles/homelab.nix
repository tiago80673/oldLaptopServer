# Homelab *role* profile — "always-on server on a laptop" behaviour plus the
# service stubs for this box. A future `vps` host imports profiles/base.nix but
# NOT this one (different role).
{ ... }:
{
  # ── Keep running with the lid shut ────────────────────────────────────────
  # The old services.logind.lidSwitch* options were REMOVED; logind is now
  # configured through the freeform settings.Login submodule (verified: the
  # option's own example shows HandleLidSwitch = "ignore").
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  # ── Never sleep/suspend (it's a server) ───────────────────────────────────
  # Canonical NixOS idiom: mask the four sleep-related systemd targets.
  # (systemd.targets.<name> is a freeform attrset, so individual leaves aren't
  # in the option index to verify — but this is the documented approach.)
  systemd.targets.sleep.enable = false;
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;

  # ── Tailscale (private access from phone/laptop; Plex streaming) ───────────
  services.tailscale.enable = true; # verified

  # ── Service stubs — enable as you reach each ROADMAP phase ─────────────────
  # All option names below verified to exist; left disabled/commented so the
  # flake stays buildable until each is actually configured.

  # Phase 3 — public web via Cloudflare Tunnel + Caddy reverse proxy
  # services.cloudflared.enable = true;   # verified — needs tunnel + creds (sops)
  # services.caddy.enable = true;         # verified — auto-TLS reverse proxy

  # Phase 4 — services (prefer native modules)
  # services.nextcloud.enable = true;     # verified
  # services.plex.enable = true;          # verified
  # services.jellyfin.enable = true;      # verified (FOSS alternative to Plex)
  # services.ntfy-sh.enable = true;       # verified (module is `ntfy-sh`, push notifications)
}
