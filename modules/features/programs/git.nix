{
  # user.email and the 1Password op-ssh-sign path differ per Machine, so Hosts set them
  flake.homeModules.git = {
    programs.git = {
      enable = true;
      ignores = [ "**/.claude/settings.local.json" ];
      settings = {
        user = {
          name = "Bert Hoogsteyns";
          signingkey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIC/8JGv7X9jvQ5hBM6QwSz6jbLV6DOvDr33OwYBCQcTj";
        };
        init.defaultBranch = "main";
        core.editor = "nvim";
        push.autoSetupRemote = true;
        gpg.format = "ssh";
        commit.gpgsign = true;
      };
    };
  };
}
