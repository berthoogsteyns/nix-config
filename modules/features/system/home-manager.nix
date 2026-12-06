{ inputs, ... }:
let
  settings = {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
    };
  };
in
{
  flake.nixosModules.home-manager = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
      settings
    ];

    programs.zsh.enable = true;
  };

  flake.darwinModules.home-manager = {
    imports = [
      inputs.home-manager.darwinModules.home-manager
      settings
    ];

    # system-wide zsh setup, so login shells get the nix-darwin PATH
    programs.zsh.enable = true;
  };
}
