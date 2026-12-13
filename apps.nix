{ config, pkgs, ... }:

{
  # 1. Разрешаем установку несвободных программ (Chrome, VS Code, Steam)
  nixpkgs.config.allowUnfree = true;

  # 2. Системные модули для программ
  programs.firefox.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  
  programs.direnv.enable = true;


  # 3. Обычные пакеты и OBS с плагинами
  environment.systemPackages = with pkgs; [
    google-chrome
    fastfetch
    vscode
    git
    
    (wrapOBS {
      plugins = with obs-studio-plugins; [
        wlrobs
        obs-pipewire-audio-capture
        obs-vkcapture
      ];
    })
  ];

  # 4. Ваши настройки AppImage и nix-ld (оставлены без изменений, они написаны верно)
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: with pkgs; [
        libxkbcommon
        wayland
        vulkan-loader
        libGL
        fontconfig
        freetype
      ];
    };
  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      glib
      gtk3
      nss
      nspr
      atk
      at-spi2-atk
      cups
      dbus
      expat
      libdrm
      libgbm
      libxkbcommon
      pango
      cairo
      alsa-lib
      mesa
      libGL
      vulkan-loader
      wayland
      systemd
      libepoxy
      libx11
      libxcomposite
      libxdamage
      libxext
      libxfixes
      libxrandr
      libxcb
      libxshmfence
    ];
  };
}
