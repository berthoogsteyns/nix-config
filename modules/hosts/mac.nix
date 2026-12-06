{ inputs, self, ... }:
{
  flake.darwinConfigurations.mac = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      self.darwinModules.base
      {
        nixpkgs.hostPlatform = "aarch64-darwin";

        networking.hostName = "mac";
        networking.localHostName = "mac";

        system.primaryUser = "berthoogsteyns";
        users.users.berthoogsteyns.home = "/Users/berthoogsteyns";

        home-manager.users.berthoogsteyns = {
          imports = [ self.homeModules.berthoogsteyns ];

          programs.git.settings = {
            user.email = "berthoogsteyns@gmail.com";
            gpg.ssh.program = "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
          };

          programs.ssh.settings."*".IdentityAgent =
            ''"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"'';

          # the app was installed by hand; nixpkgs' ghostty doesn't build on darwin
          programs.ghostty.package = null;
        };

        system.stateVersion = 6;
      }
    ];
  };
}
