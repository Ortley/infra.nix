{ pkgs, ... }:
{
  imports = [ ./core.nix ];
  boot = {
    plymouth = {
      enable = true;
      theme = "cubes";
      themePackages = with pkgs; [
        (adi1090x-plymouth-themes.override {
          selected_themes = [ "cubes" ];
        })
      ];
    };



    consoleLogLevel = 0;
    kernelParams = [
      "quiet"
      "splash"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "rd.log_priority=3"
      "vt.global_cursor_default=0"
      "rd.systemd.show_status=auto"
      "boot.shell_on_fail"
    ];

    loader.timeout = 0;
  };
}

