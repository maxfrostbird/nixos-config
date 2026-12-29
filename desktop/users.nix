{ config, pkgs, ... }:

{
  users.users."chuangzeng" = {
    isNormalUser = true;
    description = "chuangzeng";
    shell = pkgs.fish;
    extraGroups = [ "networkmanager" "wheel" "outlinevpn" "vboxusers" "libvirtd" ];
    packages = with pkgs; [
      kdePackages.kate
      # thunderbird
    ];
  };
}