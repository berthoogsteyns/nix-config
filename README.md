# nix-config

One flake for both Machines (see `GLOSSARY.md`, `docs/adr/`, and `docs/migration.md` for how it replaced the old bare dotfiles repo):

- `darwinConfigurations.mac`: nix-darwin + home-manager on the Mac
- `homeConfigurations."berthoogsteyns@work"`: standalone home-manager on Fedora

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

## Bootstrap: Fedora (work)

1. Install mainline Nix: `curl -L https://nixos.org/nix/install | sh -s -- --daemon`, then open a new terminal
   (standalone home-manager doesn't manage Nix itself, so the installer decides which Nix runs here)
2. `git clone <this repo> ~/nix-config`
3. `mv ~/.gitconfig ~/.gitconfig.old && mv ~/.zshrc ~/.zshrc.old && mv ~/.zshenv ~/.zshenv.old`
4. `cd ~/nix-config && make switch`
5. Optional cleanup of what nix replaced: `~/.local/share/zinit`, `~/.nvm`, `~/.atuin`, `~/.deno`, `~/.bun`, conda, jcode.

GUI apps (ghostty, 1Password, browsers) and KDE stay on dnf/flatpak.
