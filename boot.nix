{ config, pkgs, ... }:

{
  boot = {
    initrd = {
      systemd.tpm2.enable = false;
    };

    blacklistedKernelModules = [ "tpm_crb" "tpm_tis" ]; # Полностью отключает драйверы TPM

    # Включаем Plymouth и выбираем тему с поддержкой логотипа материнской платы
    plymouth = {
      enable = true;
      theme = "bgrt"; # Стандартная тема, которая берет логотип ASRock из BIOS и добавляет спиннер
    };

    # Скрываем сообщения systemd и ядра во время загрузки
    consoleLogLevel = 0;

    # Стабильное LTS-ядро (вместо экспериментального 6.18.63)
    kernelPackages = pkgs.linuxPackages_6_12;

    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
      "processor.max_cstate=1" # Фикс C-states для Ryzen 5 2600 (убирает случайные SIGSEGV в браузерах)
    ];

    loader = {
      systemd-boot.enable = true; # Настройка загрузчика (для systemd-boot) 
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };
  };
}