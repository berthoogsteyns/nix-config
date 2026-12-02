# nix-config

Declarative setup for Bert's machines: one flake describes every machine and the user environment on it.

## Language

**Machine**:
A physical computer this config targets (the Mac, the work laptop).
_Avoid_: box, computer, system

**Host**:
The config entry for one Machine, which picks the Profiles and Features it gets.
_Avoid_: machine config, system config

**Home**:
The user-level environment (shell, editor, CLI tools, app configs) that home-manager builds for one user on a Host.
_Avoid_: dotfiles setup, user config

**Feature**:
One self-contained capability (e.g. zsh, neovim, git) that a Host or Home can switch on.
_Avoid_: module, role, component

**Profile**:
A named bundle of Features shared by several Hosts or Homes (e.g. base, dev).
_Avoid_: preset, role

**Linked Dotfile**:
A plain config file kept as-is in the repo and linked live into the Home, so editing it takes effect without a rebuild.
_Avoid_: raw config, managed file

**Native Config**:
A program's config written as Nix options instead of as a Linked Dotfile.
_Avoid_: generated config
