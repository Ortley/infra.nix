{ lib, ... }:
{
  boot.loader = {
    timeout = lib.mkDefault 15;
    grub = {
      enable = true;
      device = "nodev";
    };
  };
}
