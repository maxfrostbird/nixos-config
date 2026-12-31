{ config, pkgs, ... }:

{
  # Разрешаем установку несвободных программ (Chrome, VS Code, Steam)
  nixpkgs.config.allowUnfree = true;

  services = {
    # Включение демона LACT
    lact.enable = true;

    # Включение Flatpak
    flatpak.enable = true;

    udev.extraRules = ''
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="fe07", MODE:="0666", TAG+="uaccess"
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="fe0c", MODE:="0666", TAG+="uaccess"
      SUBSYSTEM=="usb", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="fe07", MODE:="0666", TAG+="uaccess"
      SUBSYSTEM=="usb", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="fe0c", MODE:="0666", TAG+="uaccess"
    '';

  };

  virtualisation = {
      # Virtualbox
    virtualbox.host.enable = true;
    # установка Qemu
    # Включаем виртуализацию и Virt-Manager
    libvirtd = {
      enable = true;
      qemu.vhostUserPackages = with pkgs; [ virtiofsd ]; # для общих папок
    };
    spiceUSBRedirection.enable = true; # для проброса USB
  };
}
