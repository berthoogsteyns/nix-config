{
  flake.darwinModules.nix = {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
