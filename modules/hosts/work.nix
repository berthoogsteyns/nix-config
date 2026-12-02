{ inputs, self, ... }:
{
  # Fedora + standalone home-manager: only the Home is managed here (docs/adr/0001)
  flake.homeConfigurations."berthoogsteyns@work" = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;

    modules = [
      self.homeModules.berthoogsteyns
      {
        home.homeDirectory = "/home/berthoogsteyns";
        targets.genericLinux.enable = true;

        programs.git.settings = {
          user.email = "bhoogsteyns@fastmail.fm";
          gpg.ssh.program = "/opt/1Password/op-ssh-sign";
        };

        programs.ssh.settings."*".IdentityAgent = "~/.1password/agent.sock";

        programs.ghostty.settings = {
          gtk-tabs-location = "hidden";
          window-decoration = false;
        };
      }
    ];
  };
}
