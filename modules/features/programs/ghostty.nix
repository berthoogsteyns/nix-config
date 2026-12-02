{
  flake.homeModules.ghostty = {
    programs.ghostty = {
      enable = true;
      # installed outside nix: the macOS app by hand, dnf on Fedora (nix GUI apps on non-NixOS hit GL issues)
      package = null;
      systemd.enable = false;
      settings = {
        font-family = "CaskaydiaCove Nerd Font Mono";
        font-style = "Regular";
        font-size = 12;
        font-thicken = true;

        adjust-underline-position = "40%";
        adjust-underline-thickness = "-60%";

        cursor-style = "block";
        cursor-style-blink = true;

        shell-integration = "zsh";
        shell-integration-features = "no-cursor";

        confirm-close-surface = false;
        clipboard-paste-protection = false;
        unfocused-split-opacity = 1.0;

        theme = "cyberdream";
        cursor-color = "#ff0078";
        background-opacity = 0.8;

        maximize = true;

        keybind = [ "shift+enter=text:\\x1b\\r" ];
      };
    };
  };
}
