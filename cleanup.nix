{ config, pkgs, ... }:

{
  # Автоматическая чистка пакетов старше 14 дней каждую неделю
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
}