{ self, ... }:
{
  flake.homeModules.workstation = {
    imports = [
      self.homeModules.base
      self.homeModules.dev
      self.homeModules.neovim
      self.homeModules.zellij
      self.homeModules.nushell
      self.homeModules.ghostty
      self.homeModules.agents
    ];
  };
}
