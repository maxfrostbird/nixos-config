{ config, pkgs, ... }:

{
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