{ config, ... }:
{
  sops.secrets."password/admin".neededForUsers = true;

  users.users.admin = {
    isNormalUser = true;
    hashedPasswordFile = config.sops.secrets."password/admin".path;

    group = "users";
    extraGroups = [ "wheel" "sshaccess" ];

    openssh.authorizedKeys.keys = config.sops.secrets."globalKeys";
  };
}
