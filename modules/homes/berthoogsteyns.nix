{ self, ... }:
{
  flake.homeModules.berthoogsteyns = {
    imports = [
      self.homeModules.workstation
    ];

    home.username = "berthoogsteyns";
    home.stateVersion = "26.05";
  };
}
