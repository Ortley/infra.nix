{...}:
{
  imports = [
    ../../module/boot/minegrub.nix
    ../../module/networking/doh.nix
    ../../module/networking/profile/spg.nix
    ./cros-keyboard.nix
  ];

  services.my.poweroff-countdown = {
    enable = true;
    inputDevice = "/dev/input/by-path/platform-GOOG0007:00-event";
  };
}
