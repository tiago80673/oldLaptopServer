# Homelab + VPS Roadmap

Building a homelab on an old laptop with NixOS first; a VPS comes later for
mail, a static public IP, and anything that needs guaranteed uptime.

Architecture: one NixOS flake repo, multiple hosts (`laptop` now, `vps` later).
Public web traffic via Cloudflare Tunnel; private access via Tailscale.

---

## Phase 0 — Hardware & planning
- [ ] Confirm laptop specs (CPU arch, RAM, internal disk size)
- [ ] Plan storage: internal SSD = OS + services, USB HDD = bulk/archive
- [ ] Decide lid-closed behavior (keep running with lid shut)
- [ ] Wired ethernet if possible; set a DHCP reservation / static LAN IP
- [ ] Note down the USB HDD filesystem choice (ext4 simplest; btrfs for snapshots)

## Phase 1 — NixOS base
- [ ] Install NixOS on the laptop
- [ ] Turn this dir into a git repo + flake (`hosts/laptop`)
- [ ] Base config: hostname, user, SSH (key-only), `services.logind` lid = ignore
- [ ] Power/sleep disabled so it stays up as a server
- [ ] Secrets management: sops-nix (or agenix)
- [ ] First remote rebuild working (`nixos-rebuild --target-host`)

## Phase 2 — Storage
- [ ] Mount USB HDD declaratively by UUID (`fileSystems`)
- [ ] Pick + format archive filesystem
- [ ] Backup plan (restic — to USB now, offsite later)

## Phase 3 — Networking / access
- [ ] Tailscale (private access from phone/laptop; Plex streaming)
- [ ] Cloudflare Tunnel via `cloudflared` (public web services)
- [ ] Reverse proxy: Caddy (cleanest on NixOS, auto-TLS)

## Phase 4 — Services
Prefer native NixOS modules where they exist; Podman/oci-containers otherwise.
- [ ] Nextcloud (`services.nextcloud` — native module)
- [ ] Plex (`services.plex`) or Jellyfin (FOSS alternative — worth a look)
- [ ] ntfy (`services.ntfy-sh`) + mobile app for push notifications
- [ ] Python scripts as systemd services / timers
- [ ] Other selfhosted bits (add as ideas land)

## Phase 5 — Ops
- [ ] Nix garbage collection + store optimisation
- [ ] Automatic updates (decide manual vs `system.autoUpgrade`)
- [ ] Light monitoring (later — Grafana/Prometheus or just ntfy alerts)

---

## Future — VPS (deferred)
Stand up when a "needs its own public box" use case is real.
- [ ] Pick provider (Hetzner = cheapest good option)
- [ ] Add `hosts/vps` to the same flake
- [ ] Install via nixos-anywhere + disko
- [ ] Mail server, static IP, uptime-critical services
- [ ] Tailscale-link VPS <-> homelab so they share services privately
