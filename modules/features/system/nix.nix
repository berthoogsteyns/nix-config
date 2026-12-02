{
  flake.darwinModules.nix = {
    # nix.package is left at nix-darwin's default (mainline Nix), whichever installer bootstrapped the Mac
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
