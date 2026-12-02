{
  flake.homeModules.dev =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        nodejs
        bun
        deno
        rustup
        go
        uv
        beamPackages.elixir
        php
        lua-language-server
        luarocks
        exercism

        awscli2
        kubectl
        kubectx
        kubernetes-helm
        kops
        mongosh
      ];

      # global npm installs (e.g. pi) land in ~/.local/bin instead of the read-only nix store
      home.sessionVariables.NPM_CONFIG_PREFIX = "$HOME/.local";
    };
}
