{
  flake.homeModules.zellij =
    {
      pkgs,
      config,
      dotfiles,
      ...
    }:
    {
      home.packages = [ pkgs.zellij ];

      xdg.configFile."zellij".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/zellij";
    };
}
