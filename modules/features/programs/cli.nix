{
  flake.homeModules.cli =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        bat
        bottom
        lsd
        ripgrep
        fd
        jq
        lazygit
        nmap
        scrcpy
        streamrip
      ];
    };
}
