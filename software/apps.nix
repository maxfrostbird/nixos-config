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
  
  

  environment = {
    # Постоянные пути для разных версий Java (для Legacy Launcher и Minecraft)
    etc = {
      "jdks/java8".source = "${pkgs.jdk8}";
      "jdks/java17".source = "${pkgs.jdk17}";
      "jdks/java21".source = "${pkgs.jdk21}";
      "jdks/java25".source = "${pkgs.jdk25}";
    };

    # Обычные пакеты, OBS и Lutris с нужными зависимостями
    systemPackages = with pkgs; [
      google-chrome # Google Chrome
      vscode # Visual Studio Code
      git # Git
      maven
      gradle
      vlc # VLC
      dosbox-staging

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

    variables = {
      _JAVA_OPTIONS = "-Dawt.useSystemAAFontSettings=lcd";
    };
  };

  # Системные модули программ
  programs = {
    virt-manager.enable = true;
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
}
