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
  
  networking = {
    # Отключаем IPv6, чтобы браузер не ждал таймаутов в обход OpenVPN
    enableIPv6 = false;

    # Оставляем только быстрые DNS, убирая 192.168.1.1 и IPv6 роутера
    nameservers = [ "1.1.1.1" "1.0.0.1" ];

    networkmanager = {
      dns = "none";
      # Подключаем плагин для VPN
      plugins = [
        pkgs.networkmanager-openvpn
      ];
    };

    # смягчение проверки фаервола
    firewall.checkReversePath = "loose";
  };

}
