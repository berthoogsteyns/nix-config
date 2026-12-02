{
  flake.homeModules.nushell =
    {
      lib,
      pkgs,
      config,
      dotfiles,
      ...
    }:
    let
      dir = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/nushell";
    in
    {
      home.packages = [ pkgs.nushell ];

      xdg.configFile."nushell".source = dir;
      # nushell on macOS reads ~/Library/Application Support unless XDG_CONFIG_HOME is set
      home.file."Library/Application Support/nushell" = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin { source = dir; };
    };
}
