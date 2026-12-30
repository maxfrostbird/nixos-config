{ config, pkgs, ... }:

{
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
}