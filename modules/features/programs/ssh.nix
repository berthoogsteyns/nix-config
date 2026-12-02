{
  # the 1Password agent socket differs per Machine, so Hosts set settings."*".IdentityAgent
  flake.homeModules.ssh = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      includes = [ "config.local" ];
      settings."*".SetEnv.TERM = "xterm-256color";
    };
  };
}
