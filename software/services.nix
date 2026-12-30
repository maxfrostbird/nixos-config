{ config, pkgs, ... }:

{
  # Разрешаем установку несвободных программ (Chrome, VS Code, Steam)
  nixpkgs.config.allowUnfree = true;

  services = {
    # Включение демона LACT
    lact.enable = true;

    # Включение Flatpak
    flatpak.enable = true;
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
