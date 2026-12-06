{ self, ... }:
{
  flake.darwinModules.base = {
    imports = [
      self.darwinModules.nix
      self.darwinModules.home-manager
      self.darwinModules.homebrew
    ];
  };

  flake.nixosModules.base = {
    imports = [
      self.nixosModules.nix
      self.nixosModules.home-manager
      self.nixosModules.desktop
      self.nixosModules.onepassword
    ];
  };

  flake.homeModules.base =
    { config, ... }:
    {
      imports = [
        self.homeModules.zsh
        self.homeModules.git
        self.homeModules.ssh
        self.homeModules.cli
        self.homeModules.fonts
      ];

      # Linked Dotfiles need the repo cloned here on every Machine (docs/adr/0003)
      _module.args.dotfiles = "${config.home.homeDirectory}/nix-config/dotfiles";

      programs.home-manager.enable = true;
    };
}
