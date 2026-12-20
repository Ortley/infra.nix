{ config, pkgs, ... }:

{
  # userspace input mapping for kanata
  boot.kernelModules = [ "uinput" ];
  hardware.uinput.enable = true;

  users.groups.uinput = { };
  services.udev.extraRules = ''
    KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"
  '';
  
  services.kanata = {
    enable = true;
    keyboards.internal = {
      devices = [ ];
      extraDefCfg = "process-unmapped-keys yes";
      config = ''
        ;; Define chromebook keys that do not have kanata names...
        (deflocalkeys-linux
          rfsh 173
          fscr 372
          ovrv 120
        )

        (defsrc
          bck fwd rfsh fscr ovrv brdn brup mute vold volu   rctl lmet
        )

        (deflayer base
          f1  f2  f3   f4   f5   f6   f7   f8   f9   f10    rmet caps
        )
      '';
    };
  };

  systemd.services.kanata-internal.serviceConfig.SupplementaryGroups = [ "input" "uinput" ];

  console.keyMap = "uk";
  services.xserver.xkb.layout = "gb";
}

