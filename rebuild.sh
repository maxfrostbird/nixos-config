#!/usr/bin/env bash
set -euo pipefail

# Переходим в папку со скриптом, чтобы запускать его из любого места
cd "$(dirname "${BASH_SOURCE[0]}")"

# Автоматически подставляем текущий hostname (или замените на имя хоста из flake.nix)
HOST="$(hostname)"

rebuild() {
  echo "▶ Пересборка NixOS для конфигурации: .#${HOST}..."
  sudo nixos-rebuild switch --flake ".#${HOST}"
}

clean() {
  echo "▶ Удаление старых поколений и сборка мусора..."
  sudo nix-collect-garbage -d
  nix-collect-garbage -d
  echo "▶ Обновление меню загрузчика..."
  sudo /run/current-system/bin/switch-to-configuration boot
}

case "${1:-rebuild}" in
  rebuild)
    rebuild
    ;;
  clean)
    clean
    ;;
  all)
    rebuild
    clean
    ;;
  *)
    echo "Использование: $0 [rebuild|clean|all]"
    echo "  rebuild — пересобрать систему (по умолчанию)"
    echo "  clean   — удалить старые поколения и очистить /nix/store"
    echo "  all     — пересобрать систему и затем очистить мусор"
    exit 1
    ;;
esac