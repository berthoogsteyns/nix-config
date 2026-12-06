# Work laptop runs NixOS

Supersedes ADR 0001. The work laptop is reinstalled as NixOS (KDE Plasma) with home-manager as a NixOS module, so both Machines are fully declared here and share the same Home. We reversed 0001 because leaving the OS undeclared meant the desktop, services, drivers and GUI apps lived outside the repo, and nix-built GUI apps hit GL issues on Fedora. The cost is a reinstall and a less conventional OS on a work machine. `hardware-configuration.nix` comes from `nixos-generate-config` on the Machine itself and is committed as `modules/hosts/_work-hardware.nix`.
