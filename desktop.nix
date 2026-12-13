{ config, pkgs, ... }:

{
    services.xserver.enable = true;
    services.displayManager.sddm.enable = true;
    services.desktopManager.plasma6.enable = true;

    # Configure keymap in X11
    services.xserver.xkb = {
        layout = "ru";
        variant = "";
    };

    # Enable CUPS to print documents.
    services.printing.enable = true;

    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    security.polkit.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        # If you want to use JACK applications, uncomment this
        # jack.enable = true;
    };

    environment.systemPackages = with pkgs; [
        darkly
    ];

    qt = {
        enable = true;
        platformTheme = "kde";
    };

    environment.sessionVariables = {
        QT_PLUGIN_PATH = "/run/current-system/sw/lib/qt-6/plugins";
    };
}
