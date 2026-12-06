{
  # KDE Plasma, as the work laptop had on Fedora
  flake.nixosModules.desktop = {
    services.desktopManager.plasma6.enable = true;
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };

    networking.networkmanager.enable = true;

    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    hardware.bluetooth.enable = true;
    services.fwupd.enable = true;
    services.printing.enable = true;

    programs.firefox.enable = true;
  };
}
