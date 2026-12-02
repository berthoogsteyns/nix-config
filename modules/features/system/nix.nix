{
  flake.darwinModules.nix =
    { pkgs, ... }:
    {
      # the Mac runs Lix; without this nix-darwin would install CppNix over it
      nix.package = pkgs.lix;

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
}
