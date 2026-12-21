{ config, pkgs, ... }:

{
    users.users."chuangzeng" = {
    isNormalUser = true;
    description = "chuangzeng";
    shell = pkgs.fish;
    extraGroups = [ "networkmanager" "wheel" "outlinevpn" ];
    packages = with pkgs; [
        kdePackages.kate
        #  thunderbird
    ];
  };
}
