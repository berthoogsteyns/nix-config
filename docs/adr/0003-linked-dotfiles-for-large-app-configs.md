# Large app configs are Linked Dotfiles, not Native Config

nvim (LazyVim), zellij and the AI agent configs/skills live as plain files under `dotfiles/` and are linked with `mkOutOfStoreSymlink`, so the tools can write to them (e.g. `lazy-lock.json`) and edits apply without a rebuild. Small configs (git, zsh, starship, atuin, ssh, ghostty) are Native Config. The trade-off: Linked Dotfiles are impure and require the repo to be cloned at a fixed path (`~/nix-config`) on every Machine.
