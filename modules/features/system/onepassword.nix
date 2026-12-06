{
  # Hosts set polkitPolicyOwners: it names the user allowed to unlock with the system password
  flake.nixosModules.onepassword =
    { lib, ... }:
    {
      programs._1password.enable = true;
      programs._1password-gui.enable = true;

      nixpkgs.config.allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "1password"
          "1password-cli"
        ];
    };
}
