{
  flake.darwinModules.nix =
    { config, ... }:
    {
      # nix.package is left at nix-darwin's default (mainline Nix), whichever installer bootstrapped the Mac
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
      # Lets the primary user import paths built on remote hosts (nixos-rebuild --build-host).
      # nix-darwin's default already includes root
      nix.settings.trusted-users = [ config.system.primaryUser ];
    };

  flake.nixosModules.nix = {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    nix.settings.trusted-users = [ "@wheel" ];
  };
}
