{ config, ... }:
{
  sops.secrets."password/bossman".neededForUsers = true;
  
  users.users.bossman = {
    isNormalUser = true;
    hashedPasswordFile = config.sops.secrets."password/bossman".path;

    createHome = true;
    home = "/home/bossman";

    extraGroups = [ "wheel" "networkmanager" ];
  };

  home-manager.users.bossman = { lib, ...}: {
    home.stateVersion = lib.trivial.release;
  };
}
