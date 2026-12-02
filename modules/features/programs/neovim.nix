{
  flake.homeModules.neovim =
    {
      pkgs,
      config,
      dotfiles,
      ...
    }:
    {
      home.packages = with pkgs; [
        neovim
        tree-sitter
      ];

      xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/nvim";
    };
}
