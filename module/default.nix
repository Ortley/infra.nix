{ hostname, lib, ... }:
{
  imports = [
    ./user
    ./nix.nix
    ./sops.nix
  ];

  config.networking.hostName = hostname;
  config.system.stateVersion = lib.mkDefault "26.05";
}
