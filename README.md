# nix-config

One flake for both Machines (see `GLOSSARY.md`, `docs/adr/`, and `docs/migration.md` for how it replaced the old bare dotfiles repo):

- `darwinConfigurations.mac`: nix-darwin + home-manager on the Mac
- `nixosConfigurations.work`: NixOS + home-manager on the work laptop

Layout follows [n3rsti/nix-config](https://github.com/n3rsti/nix-config): every file in `modules/` is auto-imported;
`features/` → `profiles/` → `homes/` + `hosts/`. Big app configs live in `dotfiles/` and are linked live,
so this repo **must be cloned at `~/nix-config`**.

```sh
make build    # build without activating
make switch   # build + activate (picks mac or work by OS)
make update   # bump flake.lock
```

## Bootstrap: Mac

1. Remove any existing Nix install (e.g. `/nix/nix-installer uninstall` for a Determinate-installed one)
2. Bootstrap Nix with the Lix installer (nix-darwin recommends it because it ships an uninstaller):
   `curl -sSf -L https://install.lix.systems/lix | sh -s -- install`, then open a new terminal.
   The installer only bootstraps: the first `make switch` replaces it with mainline Nix, nix-darwin's default.
3. `mv ~/.gitconfig ~/.gitconfig.old`: it would override the generated `~/.config/git/config`
4. `cd ~/nix-config && make switch` from a real terminal (sudo needs a TTY, so not via an agent's `!`). If nix-darwin refuses to overwrite `/etc/zshrc`, `/etc/bashrc` etc.,
   do what its error says: `sudo mv /etc/<file> /etc/<file>.before-nix-darwin`, then retry.
   Existing home files it replaces are moved aside as `*.backup`.
5. Clean up what nix now provides or was pruned (done on this Mac on 2026-12-02, see `docs/migration.md`):
   - `brew uninstall` all formulae (`brew leaves`): they come from nix now or were dropped
   - `brew uninstall --cask aerospace alacritty hammerspoon wezterm font-caskaydia-cove-nerd-font font-inconsolata`
   - delete unused configs: `~/.config/{aerospace,alacritty,wezterm,kitty,helix,yabai,skhd,karabiner,fish}`, `~/.hammerspoon`
6. Once happy, set `homebrew.onActivation.cleanup = "zap"` in `modules/features/system/homebrew.nix`.

## Bootstrap: NixOS (work)

1. Back up anything on the Fedora install that isn't in git; the disk gets wiped.
2. Boot the NixOS graphical installer (KDE Plasma ISO), match the release to `system.stateVersion` in
   `modules/hosts/work.nix`, and install with:
   - user `berthoogsteyns` (the config expects that name; its password stays the one set here)
   - partitioning: **Erase disk**, **Swap (with Hibernate)**, **Encrypt system** (root and swap share the passphrase)
   - whatever desktop the installer offers: the first switch replaces it with this config
3. Note the keyboard layout, time zone and locale from `/etc/nixos/configuration.nix` and put any that differ from
   the defaults into `modules/hosts/work.nix` (it sets `Europe/Brussels` and leaves the rest at NixOS defaults).
4. `nix-shell -p git --run 'git clone https://github.com/berthoogsteyns/nix-config.git ~/nix-config'`
5. `nixos-generate-config --show-hardware-config > ~/nix-config/modules/hosts/_work-hardware.nix`
   (replaces the placeholder). It includes root's LUKS device but not swap's, so add these to it before the closing `}`:
   - the swap line from `/etc/nixos/configuration.nix`: `boot.initrd.luks.devices."luks-<uuid>".device = "/dev/disk/by-uuid/<uuid>";`.
     Skip its `keyFile` and `boot.initrd.secrets` lines: they would put the swap key in the initrd on the unencrypted
     boot partition. systemd's boot stage reuses the root passphrase for swap, so you still type it once.
   - `boot.resumeDevice = "<the device path in swapDevices>";` so hibernation resumes from swap.

   Then commit it.
6. `cd ~/nix-config && make switch` (runs `sudo nixos-rebuild switch --flake .#work`), then reboot.
7. Test `systemctl hibernate` once. Then in System Settings → Power Management, set the sleep mode to
   **Standby, then hibernate**: Plasma handles the lid while you're logged in, so the config's lid setting only covers
   the login screen.
