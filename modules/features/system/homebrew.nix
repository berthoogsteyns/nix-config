{
  # GUI apps not packaged in nixpkgs for darwin. Ghostty, iTerm2, Rex and 1Password were installed by hand and stay unmanaged.
  flake.darwinModules.homebrew = {
    homebrew = {
      enable = true;
      # shortcut: nothing is uninstalled on switch; set to "zap" once this list is trusted
      onActivation.cleanup = "none";

      taps = [
        "distroav/distroav"
        "jurplel/tap"
        "rajivm1991/droiddock"
      ];

      casks = [
        "amethyst"
        "android-commandlinetools"
        "android-platform-tools"
        "bluesnooze"
        "distroav"
        "droiddock"
        "instant-space-switcher"
        "keycastr"
        "libndi"
        "obs"
        "skim"
        "spaceman"
        "stats"
        "temurin"
        "vorssaint"
        "jellyfin-media-player"
      ];
    };
  };
}
