# Migration from the bare dotfiles repo

Record of the move from `~/.dotfiles` (a bare git repo with `$HOME` as its work tree) to this flake.
Architectural decisions with real trade-offs are in `docs/adr/`; this file holds the rest.

## Source

- The Fedora machine's last push to the old repo (`ca1c989`, "sync all dev, agent and KDE configs") was the baseline.
  It was newer than the Mac's copy, so Mac-only edits to `.zshrc`, nvim and zellij were dropped in favour of it.
- That push had rewritten the old repo's history. The Mac's 11 local commits were the same changes with different
  hashes, so no committed work was lost.

## Decisions

| Topic | Decision |
| --- | --- |
| Nix implementation | Mainline Nix on both Machines. The Mac was bootstrapped with the Lix installer (nix-darwin's recommendation, for its uninstaller); nix-darwin then manages mainline Nix by default. |
| Mac | nix-darwin + home-manager as a module. |
| Work laptop | Reinstalled as NixOS (KDE Plasma) + home-manager as a module (ADR 0004, superseding the Fedora plan in ADR 0001). |
| Repo | Normal git repo at `~/nix-config` on every Machine (Linked Dotfiles depend on that path, ADR 0003). Public on GitHub (`berthoogsteyns/nix-config`, pushed 2026-12-06); synced Claude skills and the Codex project list are gitignored because they carry account IDs and local paths. |
| Layout | Copied from n3rsti/nix-config, plus `darwinModules` (ADR 0002). No CI, sops, comin or remote builders. |
| nixpkgs | One input: `nixpkgs-unstable`. |
| Secrets | No sops. 1Password SSH agent + commit signing; untracked `~/.secrets.zsh` sourced if present. |
| Git identity | Same name and signing key everywhere; gmail on `mac`, fastmail on `work`. |
| Host names | `mac` (also the macOS hostname, was `mac-berthoogsteyns`) and `work`. |
| macOS defaults | Not declared yet. |
| Homebrew | GUI casks only, `cleanup = "none"` until the list is trusted, then `"zap"`. |
| Unmanaged Mac apps | Ghostty, iTerm2, Rex, 1Password (hand-installed), plus amethyst/iTerm2/Rex settings. |
| Work laptop GUI apps | Plasma, ghostty, 1Password and Firefox are declared; any other app from Fedora must be added to the config. |

## Old → new

| Before | Now |
| --- | --- |
| zinit + oh-my-zsh snippets | home-manager `programs.zsh` (autosuggestions, syntax highlighting, omz `git sudo kubectl colored-man-pages`, you-should-use) |
| `.zshrc` / `.zshenv` / `.profile` PATH hacks | `home.sessionPath` + `home.sessionVariables` |
| nvm, fnm, curl installers (bun, deno, cargo env, atuin), conda, pipx, python@3.x | nixpkgs: nodejs, bun, deno, rustup, go, uv, atuin |
| global `npm i -g` into nvm's node | `NPM_CONFIG_PREFIX=~/.local` |
| `.gitconfig` | `~/.config/git/config` via `programs.git` |
| `.ssh/config` | `programs.ssh`; local additions go in `~/.ssh/config.local` |
| starship, atuin, direnv, ghostty configs | Native Config in `modules/features/programs/` |
| `.config/{nvim,zellij,nushell,opencode}`, `.claude`, `.agents/skills`, `.pi/agent`, `.codex` | Linked Dotfiles in `dotfiles/` |
| `.claude/skills` (symlinks into `.agents/skills`) | both link to one `dotfiles/agents/skills` |
| Homebrew CLI formulae | nixpkgs (`cli` and `dev` Features) |
| Nerd font casks | `nerd-fonts.caskaydia-cove`, `inconsolata` from nixpkgs |

## Dropped

- **jcode**: Claude and Codex SessionStart hooks, nvim `sidekick.lua`, PATH entries.
- **KDE/Plasma theming** (ChromeOS themes, kwin scripts, plasmoids, aurorae, konsole), niri and DankMaterialShell configs.
- **Mac tools**: aerospace, hammerspoon, karabiner, yabai, skhd, wezterm, alacritty, kitty, helix.
- **Formulae**: postgresql@14/15, podman, qemu, syncthing, mongocli, pinentry-mac, thefuck, unbound, wimlib, streamrip.
- **Not ported**: `.bashrc`/`.bash_profile`, `~/.mcp.json`, `~/.zfunc` contents (the `fpath` entry is kept), lazygit config (was empty).

## Changes made on the Mac (2026-12-02)

One-off actions outside the flake, done by hand during the switch:

- Reinstalled Nix with the Lix installer (old Determinate-installed Nix 2.20.5 had lost its `_nixbld` users).
  The first switch briefly pinned `nix.package = pkgs.lix`; that was reverted so nix-darwin runs mainline Nix.
- Moved `~/.gitconfig` → `~/.gitconfig.old` (it would override the generated `~/.config/git/config`).
- `make switch` renamed these to `*.backup`:
  `~/.zshrc`, `~/.zshenv`, `~/.zprofile`, `~/.ssh/config`, `~/.config/{nvim,zellij,opencode,starship.toml}`,
  `~/.config/atuin/config.toml`, `~/.config/ghostty/config`, `~/.config/git/ignore`,
  `~/.claude/{settings.json,skills,ponytail-statusline.sh}`, `~/.agents/skills`, `~/.pi/agent/{settings.json,skills}`.
- Deleted from `~/.local/bin`: `uv`, `uvx`, and the zsh-snap plugin links (`enhancd`, `ls`, `ohmyzsh.plugins.*`, `zsh-*`).
  Kept: `claude`, `code`, `demucs`, `ngrok`, `yt-dlp`, `init_dotfiles.sh`.
- Deleted `~/.atuin`, `~/.hammerspoon`, `~/.config/{aerospace,alacritty,wezterm,kitty,helix,yabai,skhd,karabiner,fish}`.
- Homebrew: uninstalled every formula from `brew leaves` (and orphans they left), yabai, skhd;
  casks aerospace (and untapped `nikitabobko/tap`), alacritty, hammerspoon, wezterm, `font-caskaydia-cove-nerd-font`, `font-inconsolata`.
- Then also `sketchybar`, `spicetify-cli`, `unrar` (from untrusted taps, so `brew leaves` had hidden them). No formulae remain.

## Still to do

1. Install NixOS on the work laptop (see README).
2. Archive the old bare `dotfiles` repo.
3. Switch Homebrew cleanup to `"zap"`.
