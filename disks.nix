{ config, pkgs, ... }:

{
  # Диск для игр (ext4)
  fileSystems."/media/chuangzeng/Games" = {
    device = "/dev/disk/by-uuid/2abdcc60-3418-4556-93a2-b9f44b93a286";
    fsType = "ext4";
    options = [
      "nofail"
      "x-systemd.automount"
    ];
  };

  # Раздел "Закачки" (NTFS)
  fileSystems."/media/chuangzeng/Downloads" = {
    device = "/dev/disk/by-uuid/18B45DC0B45DA154";
    fsType = "ntfs3"; # быстрый драйвер ядра (если возникнут проблемы, замените на "ntfs")
    options = [
      "uid=1000" # ваш пользователь (проверьте командой id)
      "gid=100"  # группа users
      "dmask=022"
      "fmask=133"
      "nofail"
      "x-systemd.automount"
    ];
  };

  # Раздел "Проекты" (NTFS)
  fileSystems."/media/chuangzeng/Projects" = {
    device = "/dev/disk/by-uuid/6CFE6996FE69597A";
    fsType = "ntfs3";
    options = [
      "uid=1000"
      "gid=100"
      "dmask=022"
      "fmask=133"
      "nofail"
      "x-systemd.automount"
    ];
  };
}
