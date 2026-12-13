{ config, pkgs, ... }:

{
    users.users."chuangzeng" = {
    isNormalUser = true;
    description = "chuangzeng";
    extraGroups = [ "networkmanager" "wheel" "outlinevpn" ];
    packages = with pkgs; [
        kdePackages.kate
        #  thunderbird
    ];
  };
}
