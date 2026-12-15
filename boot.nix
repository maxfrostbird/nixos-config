{ config, pkgs, ... }:

{
  boot = {
    initrd = {
      systemd.tpm2.enable = false;
      
      
    };

    blacklistedKernelModules = [ "tpm_crb" "tpm_tis" ];

    #plymouth = {
      #enable = true;
      #theme = "bgrt";
    #};

    consoleLogLevel = 0;
    kernelPackages = pkgs.linuxPackages_6_12;

    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
      "processor.max_cstate=1"
    ];

    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };
  };
}
