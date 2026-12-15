{ config, pkgs, ... }:

{
    systemd.coredump.enable = false;

    xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.kdePackages.xdg-desktop-portal-kde ];
        config.common.default = "kde";
    };

    services = {
        xserver = {
            enable = true;
            xkb = {
                layout = "ru";
                variant = "";
            };
        };
        displayManager.sddm.enable = true;
        desktopManager.plasma6.enable = true;
        printing.enable = true;
        pulseaudio.enable = false;
        
        pipewire = {
            enable = true;
            alsa.enable = true;
            alsa.support32Bit = true;
            pulse.enable = true;
        };
    };

    security = {
        rtkit.enable = true;
        polkit.enable = true;
    };
}
