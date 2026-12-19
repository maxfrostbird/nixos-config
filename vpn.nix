{ config, pkgs, ... }:

{
  # подключение пакетов для TUN
  environment.systemPackages = with pkgs; [
    v2rayn
    xray
    sing-box
    v2ray-geoip
    v2ray-domain-list-community
    openvpn
  ];

  # смягчение проверки фаервола
  networking.firewall.checkReversePath = "loose";

  # Подключаем плагин для VPN
  networking.networkmanager.plugins = [
    pkgs.networkmanager-openvpn
  ];
}
