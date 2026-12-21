{ config, pkgs, ... }:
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

    home.packges = with pkgs; 
    [ # games
      ace-of-penguins
      armagetronad
      asc
      blobby
      gamemode
      greed
      gzdoom
      libremines
      prismlauncher
      rigsofrods-bin
    ] ++ [ # dev/cli
      bluez
      cargo
      clang
      exiftool
      git
      htop
      networkmanager
      nixd
      python315
      libnotify
      rclone
      dbus
      sshfs
    ] ++ [ # apps
      alacritty
      anki
      cheese
      firefox
      gnome-video-effects
      kdePackages.ark
      kdePackages.dolphin
      kdePackages.dolphin-plugins
      kdePackages.filelight
      kdePackages.kolourpaint
      kdePackages.kservice
      libreoffice
      obsidian
      protonmail-desktop
      super-productivity
    ] ++ [ # DE
      ( rofi.override { plugins = [ rofi-calc ]; } )
      brightnessctl
      hyprland
      papirus-icon-theme
      swaybg
      swaynotificationcenter
      udisks2
      waybar
    ] ++ [ # audio
      mpd
      pavucontrol
      playerctl
      strawberry
      wireplumber
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-ugly
      gst_all_1.gstreamer
      pulseaudio
    ] ++ [ # fonts
      font-awesome
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only
    ];

    xdg.configFile."rofi" = {
      source = import ./rofi.nix;
      recursive = true;
    };
    xdg.configFile."hypr" = {
      source = import ./hyprland.nix;
      recursive = true;
    };
    xdg.configFile."nvim" = {
      source = ./config/nvim;
      recursive = true;
    };

    programs.obsidian = {
      enable = true;
      vaults.notes.target = "Documents/Obsidian";
      package = null;
    };
    programs.git = {
      enable = true;
      lfs.enable = true;
      package = null;
    };


    wayland.windowManager.hyprland = {
      enable = true;
      
      package = pkgs.hyprland;
      portalPackage = null;

      systemd.enable = true;
    };
  };
}
