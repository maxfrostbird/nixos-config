{ config, pkgs, ... }:

{
  boot = {
    # ОТКЛЮЧЕНИЕ ОЖИДАНИЯ /dev/tpmrm0 - для ускорения загрузки
    initrd = {
      systemd.tpm2.enable = false;
    };

    # черный список с модулями 
    blacklistedKernelModules = [ "tpm_crb" "tpm_tis" ];

    # включение загрузочной заставки Plymouth
    plymouth = {
      enable = true;
      theme = "bgrt"; # Логотип ASRock из BIOS + крутящийся спиннер
    };
    consoleLogLevel = 0;

    # настройки ядра
    kernelPackages = pkgs.linuxPackages_6_12;
    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
      "plymouth.use-simpledrm"
      "processor.max_cstate=1"
      "systemd.mask=tpm2.target"
      "systemd.mask=dev-tpmrm0.device"
    ];

    # загрузчик
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };
  };
}
