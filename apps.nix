{ config, pkgs, ... }:

{
  # Разрешаем установку несвободных программ (Chrome, VS Code, Steam)
  nixpkgs.config.allowUnfree = true;

  # Включение демона LACT
  services.lact.enable = true;

  # Включение Flatpak
  services.flatpak.enable = true;

  # Постоянные пути для разных версий Java (для Legacy Launcher и Minecraft)
  environment.etc = {
    "jdks/java8".source = "${pkgs.jdk8}";
    "jdks/java17".source = "${pkgs.jdk17}";
    "jdks/java21".source = "${pkgs.jdk21}";
  };

  # Обычные пакеты, OBS и Lutris с нужными зависимостями
  environment.systemPackages = with pkgs; [
    google-chrome # Google Chrome
    fastfetch # он же neofetch
    vscode # Visual Studio Code
    git # Git
    maven
    gradle
    vlc # VLC
    # jetbrains.idea

    # Правильная системная установка Lutris через override вместо programs.lutris
    (lutris.override {
      extraPkgs = pkgs: with pkgs; [
        wineWow64Packages.stable
        winetricks
        mangohud
        gamemode
        proton-ge-bin
      ];
    })
    
    # установка OBS Studio
    (wrapOBS {
      plugins = with obs-studio-plugins; [
        wlrobs
        obs-pipewire-audio-capture
        obs-vkcapture
      ];
    })
  ];

  # Системные модули программ
  programs = {
    # Firefox
    firefox.enable = true;
    
    # Gamemode
    gamemode.enable = true;

    # Steam
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };

    # Java
    java = {
      enable = true;
      package = pkgs.jdk21;
    };

    direnv.enable = true;

    appimage = {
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

    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        # Базовые библиотеки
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

        # Библиотеки для Minecraft (LWJGL и звук)
        glfw
        openal
        flite
        udev
        stdenv.cc.cc.lib
        libXcursor
        libXxf86vm
        libXrender
        libXtst
        libXi
      ];
    };
  };

  environment.variables = {
    _JAVA_OPTIONS = "-Dawt.useSystemAAFontSettings=lcd";
  };
}
