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
          # the installer picked it for this laptop's hardware
          boot.kernelPackages = pkgs.linuxPackages_latest;

          # for deploys from the Mac (README); ~/.ssh/authorized_keys on the laptop is still honoured
          services.openssh = {
            enable = true;
            settings = {
              PasswordAuthentication = false;
              KbdInteractiveAuthentication = false;
              PermitRootLogin = "no";
            };
          };
          users.users.berthoogsteyns.openssh.authorizedKeys.keys = [
            # 1Password "Private" key
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGHKeTpCheNmG2SA5LwLN7oVaS8M+rJdB+YILPgmwSnb"
          ];

          # lid close sleeps, then hibernates so the disk key leaves RAM; needs the encrypted swap (README).
          # Plasma handles the lid itself while logged in: set its sleep mode to "Standby, then hibernate"
          services.logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
          systemd.sleep.settings.Sleep.HibernateDelaySec = "2h";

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
