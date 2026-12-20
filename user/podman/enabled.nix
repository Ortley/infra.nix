{ pkgs, ... }:
{
  users.users.podman = {
    isNormalUser = true;

    createHome = true;
    home = "/home/podman";

    extraGroups = [ "sshaccess" "music" ];

    shell = pkgs.bash;
    linger = true;

    autoSubUidGidRange = true;
  };

  virtualisation.podman = {
    enable = true;
    extraPackages = [ pkgs.bash ];
  };
}
