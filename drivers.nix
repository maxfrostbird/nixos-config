{ config, pkgs, ... }:

{
  # Разрешаем несвободные пакеты (нужно для драйвера NVIDIA)
  nixpkgs.config.allowUnfree = true;

  # Графика и 32-битные библиотеки (нужны для Steam и игр)
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    nvidia = {
      modesetting.enable = true;     # Обязательно для Wayland и Explicit Sync
      powerManagement.enable = true; # Исправляет артефакты после выхода из сна
      open = false;                  # Обязательно false для GTX 1060 (Pascal)
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    };
  };

  # Активируем драйвер NVIDIA
  services.xserver.videoDrivers = [ "nvidia" ];

  

  # Перевод Chrome, VS Code и OBS в нативный режим Wayland
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    POWERDEVIL_NO_DDCUTIL = "1"; # Убирает 73-секундное ожидание шины I2C двух мониторов
  };
}
