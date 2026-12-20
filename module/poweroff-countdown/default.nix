{ config, pkgs, lib, ... }:
let
  cfg = config.services.my.poweroff-countdown;
  script = pkgs.replaceVars ./script.py {
      appIcon = cfg.appIcon;
      inputDevice = cfg.inputDevice;
      shutdownTime = cfg.shutdownTime;
      notifySend = "${pkgs.libnotify}/bin/notify-send";
    };
in {
  options.services.my.poweroff-countdown = {
    enable = lib.mkEnableOption "poweroff-countdown";

    inputDevice = lib.mkOption {
      type = lib.types.path;
      example = "/dev/input/by-path/platform-GOOG0007:00-event";
      description = "Path for the power button input device";
    };

    appIcon = lib.mkOption {
      type = lib.types.path;
      default = ./power.png;
      description = "Path to the icon shown on the notification";
    };

    shutdownTime = lib.mkOption {
      type = lib.types.float;
      default = 5;
      description = "Hold time to trigger a shutdown (visual only. configure the real time elsewhere)";
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.user.services.poweroff-countdown = {
      description = "Power countdown notifier";
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];

      serviceConfig = {
        ExecStart = "${pkgs.python3}/bin/python ${script}";
        Restart = "on-failure";
        RestartSec = 3;
      };
    };
  };
}
