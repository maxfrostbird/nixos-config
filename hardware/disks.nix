{ config, pkgs, ... }:

{
  # Диск для игр (ext4)
  fileSystems."/media/chuangzeng/Games" = {
    device = "/dev/disk/by-uuid/2abdcc60-3418-4556-93a2-b9f44b93a286";
    fsType = "ext4";
    noCheck = true;
    options = [
      "nofail"
      "noauto"
      "x-systemd.automount"
      "x-systemd.device-timeout=3s"
    ];
  };

  # Раздел "Закачки" (NTFS)
  fileSystems."/media/chuangzeng/Downloads" = {
    device = "/dev/disk/by-uuid/18B45DC0B45DA154";
    fsType = "ntfs3";
    noCheck = true;
    options = [
      "uid=1000"
      "gid=100"
      "dmask=022"
      "fmask=133"
      "nofail"
      "noauto"
      "x-systemd.automount"
      "x-systemd.device-timeout=3s"
    ];
  };

  # Раздел "Проекты" (NTFS)
  fileSystems."/media/chuangzeng/Projects" = {
    device = "/dev/disk/by-uuid/6CFE6996FE69597A";
    fsType = "ntfs3";
    noCheck = true;
    options = [
      "uid=1000"
      "gid=100"
      "dmask=022"
      "fmask=133"
      "nofail"
      "noauto"
      "x-systemd.automount"
      "x-systemd.device-timeout=3s"
    ];
  };
}
