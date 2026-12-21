# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  # подключаемые файлы конфигурации
  imports =
    [
      ./boot.nix
      ./hardware-configuration.nix
      ./desktop.nix
      ./drivers.nix
      ./disks.nix
      ./users.nix
      ./apps.nix
      ./cleanup.nix # NEW
      ./bluetooth.nix
      ./vpn.nix
    ];

  # ОТКЛЮЧЕНИЕ СНА
  systemd.targets.sleep.enable = false;

  # ЧАСЫ И СЕТЬ
  # - Имя хоста
  networking.hostName = "nixos";
  # - Включение менеджера сети
  networking.networkmanager.enable = true; 
  # - Автоматическое определение USB устройств
  hardware.usb-modeswitch.enable = true;
  # - Часовой пояс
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

  # включение polkit и rtkit
  security = {
    rtkit.enable = true;
    polkit.enable = true;
  };

  # консоль и связка с fish
  environment = {
    systemPackages = with pkgs; [
      alacritty
      fastfetch # он же neofetch
      starship
    ];
    sessionVariables = {
      TERMINAL = "alacritty";
    };
  };
  programs.fish.enable = true;

  # разрешение проприетарных программ
  nixpkgs.config.allowUnfree = true;
  # включение flake на постоянной основе
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  # версия системы
  system.stateVersion = "26.05";
}
