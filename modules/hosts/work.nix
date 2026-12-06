{ inputs, self, ... }:
{
  # NixOS + home-manager as a module, like the Mac (docs/adr/0004)
  flake.nixosConfigurations.work = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.base
      ./_work-hardware.nix
      (
        { pkgs, ... }:
        {
          nixpkgs.hostPlatform = "x86_64-linux";

          networking.hostName = "work";
          time.timeZone = "Europe/Brussels";

          boot.loader.systemd-boot.enable = true;
          boot.loader.efi.canTouchEfiVariables = true;

          # the installer creates this user with its password; mutableUsers (default) keeps that password
          users.users.berthoogsteyns = {
            isNormalUser = true;
            description = "Bert Hoogsteyns";
            extraGroups = [
              "wheel"
              "networkmanager"
            ];
            shell = pkgs.zsh;
          };
          programs._1password-gui.polkitPolicyOwners = [ "berthoogsteyns" ];

          home-manager.users.berthoogsteyns = {
            imports = [ self.homeModules.berthoogsteyns ];

            programs.git.settings = {
              user.email = "bhoogsteyns@fastmail.fm";
              gpg.ssh.program = "${pkgs._1password-gui}/bin/op-ssh-sign";
            };

            programs.ssh.settings."*".IdentityAgent = "~/.1password/agent.sock";

            programs.ghostty.settings = {
              gtk-tabs-location = "hidden";
              window-decoration = false;
            };
          };

          # match the NixOS release the installer ISO was (see README)
          system.stateVersion = "26.11";
        }
      )
    ];
  };
}
