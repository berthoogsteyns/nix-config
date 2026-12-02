{ inputs, ... }:
{
  flake.darwinModules.home-manager = {
    imports = [
      inputs.home-manager.darwinModules.home-manager
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
    };

    # system-wide zsh setup, so login shells get the nix-darwin PATH
    programs.zsh.enable = true;
  };
}
