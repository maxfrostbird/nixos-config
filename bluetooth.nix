{ config, pkgs, ... }:

{
  # подключаем Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      Input = {
        ClassicBondedOnly = false;
      };
    };
  };

  # Разрешаем работу уdev-правил для геймпадов PlayStation (DualShock 4 / DualSense)
  hardware.steam-hardware.enable = true;

  # Если используете стандартный Bluetooth в KDE, blueman лучше убрать, чтобы они не мешали друг другу
  # services.blueman.enable = true;

  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="0bda", ATTR{idProduct}=="8771", ATTR{power/autosuspend}="-1", ATTR{power/control}="on"
  '';
}
