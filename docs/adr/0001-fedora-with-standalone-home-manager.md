# Work laptop stays on Fedora with standalone home-manager

**Superseded by ADR 0004** (work laptop runs NixOS).

The work laptop keeps Fedora as its OS and only the Home is managed by Nix (standalone home-manager), while the Mac gets full system management via nix-darwin. We chose this over reinstalling as NixOS to keep the work machine's OS conventional; the cost is that nothing system-level on Fedora (desktop, services, drivers) is declared here.
