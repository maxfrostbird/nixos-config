{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    v2rayn
    xray
    sing-box
    v2ray-geoip
    v2ray-domain-list-community
    openvpn
  ];

  networking.firewall.checkReversePath = "loose";

  networking.networkmanager.plugins = [
    pkgs.networkmanager-openvpn
  ];
}
