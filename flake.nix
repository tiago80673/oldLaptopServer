{
  description = "Homelab + VPS nix-config (flake-parts) — oldlaptop now, vps later";

  inputs = {
    # Pinned to the current stable, nixos-26.05.
    # NOTE: mcp-nixos / search.nixos.org had not indexed 26.05 yet at scaffold
    # time (its "stable" alias still pointed at 25.11), so every option/package
    # name below was verified against the 25.11 index — a safe proxy, since
    # names are frozen across a single release bump. Re-confirm on first rebuild.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ self, nixpkgs, flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      flake = {
        nixosConfigurations.oldlaptop = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [ ./hosts/oldlaptop ];
        };
      };

      perSystem =
        { pkgs, ... }:
        {
          # `nix fmt` — official RFC-style formatter (attribute is plain `nixfmt`
          # now; the old `nixfmt-rfc-style` alias was removed).
          formatter = pkgs.nixfmt;

          devShells.default = pkgs.mkShell {
            packages = with pkgs; [
              nixfmt
              sops
              age
              ssh-to-age
            ];
          };
        };
    };
}
