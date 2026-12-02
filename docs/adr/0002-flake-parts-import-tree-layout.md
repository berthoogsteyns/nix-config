# Every file is a flake-parts module, auto-imported

Layout follows github.com/n3rsti/nix-config: `flake-parts` + `import-tree` load every `.nix` file under `modules/`, and each file exports `flake.darwinModules.<name>` and/or `flake.homeModules.<name>`. Features compose into Profiles, which Hosts pick from. Files prefixed `_` are not auto-imported. Chosen so adding a Feature is "drop in a file", at the cost of a less obvious entry point than a hand-written `flake.nix`.
