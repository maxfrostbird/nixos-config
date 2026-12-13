# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./desktop.nix
      ./drivers.nix
      ./disks.nix
      ./users.nix
      ./apps.nix
      ./bluetooth.nix
      ./vpn.nix
    ];

  # Стабильное LTS-ядро (вместо экспериментального 6.18.63)
  boot.kernelPackages = pkgs.linuxPackages_6_12;

  # Фикс C-states для Ryzen 5 2600 (убирает случайные SIGSEGV в браузерах)
  boot.kernelParams = [
    "processor.max_cstate=1"
  ];

  # отключение сна
  systemd.targets.sleep.enable = false;
  
  # Отключает ожидание /dev/tpmrm0 на основном этапе загрузки (Stage 2)
  systemd.tpm2.enable = false;

  # Если используется systemd в initrd (Stage 1), отключите TPM и там
  boot.initrd.systemd.tpm2.enable = false;

  # Загрузчик
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Часы и сеть
  networking.hostName = "nixos"; # Define your hostname.
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Moscow";

  # Локализация
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.05";
}
