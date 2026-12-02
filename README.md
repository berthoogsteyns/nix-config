# nix-config

One flake for both Machines (see `GLOSSARY.md`, `docs/adr/`):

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

1. Remove the old Determinate-installed Nix: `/nix/nix-installer uninstall`
2. Install upstream Nix: `curl -L https://nixos.org/nix/install | sh -s -- --daemon`, then open a new terminal
3. `mv ~/.gitconfig ~/.gitconfig.old`: it would override the generated `~/.config/git/config`
4. `cd ~/nix-config && make switch`. If nix-darwin refuses to overwrite `/etc/zshrc`, `/etc/bashrc` etc.,
   do what its error says: `sudo mv /etc/<file> /etc/<file>.before-nix-darwin`, then retry.
   Existing home files it replaces are moved aside as `*.backup`.
5. Clean up what nix now provides or was pruned:
   - `brew uninstall` all formulae (`brew leaves`): they come from nix now or were dropped
   - `brew uninstall --cask aerospace alacritty hammerspoon wezterm font-caskaydia-cove-nerd-font font-inconsolata`
   - delete unused configs: `~/.config/{aerospace,alacritty,wezterm,kitty,helix,yabai,skhd,karabiner,fish}`, `~/.hammerspoon`
6. Once happy, set `homebrew.onActivation.cleanup = "zap"` in `modules/features/system/homebrew.nix`.

## Bootstrap: Fedora (work)

1. Install Nix: `curl -L https://nixos.org/nix/install | sh -s -- --daemon`, then open a new terminal
2. `git clone <this repo> ~/nix-config`
3. `mv ~/.gitconfig ~/.gitconfig.old && mv ~/.zshrc ~/.zshrc.old && mv ~/.zshenv ~/.zshenv.old`
4. `cd ~/nix-config && make switch`
5. Optional cleanup of what nix replaced: `~/.local/share/zinit`, `~/.nvm`, `~/.atuin`, `~/.deno`, `~/.bun`, conda, jcode.

GUI apps (ghostty, 1Password, browsers) and KDE stay on dnf/flatpak.
