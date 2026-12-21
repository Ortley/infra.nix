{ config, ... }:
{
  sops.secrets."password/ortley".neededForUsers = true;
  
  users.users.ortley = {
    isNormalUser = true;
    hashedPasswordFile = config.sops.secrets."password/ortley".path;

    group = "users";
    extraGroups = [ "wheel" "networkmanager" ];
  };
}
