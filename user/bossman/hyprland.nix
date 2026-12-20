{ pkgs, config }:
let 
  substitutions = {
    "@waybar@"        = "${pkgs.waybar}/bin/waybar";
    "@swaybg@"        = "${pkgs.swaybg}/bin/swaybg";
    "@wallpaper@"     = "${./data/chamber.png}";
    "@alacritty@"     = "${pkgs.alacritty}/bin/alacritty";
    "@firefox@"       = "${pkgs.firefox}/bin/firefox";
    #"@dolphin@"       = "${pkgs.kdePackages.dolphin}/bin/dolphin";
    "@wpctl@"         = "${pkgs.wireplumber}/bin/wpctl";
    "@brightnessctl@" = "${pkgs.brightnessctl}/bin/brightnessctl";
    "@playerctl@"     = "${pkgs.playerctl}/bin/playerctl";
    "@powermenu@"     = "${config.xdg.configHome}/rofi/powermenu/current/powermenu.sh";
    "@launcher@"      = "${config.xdg.configHome}/rofi/launchers/current/launcher.sh";
  };

  output = builtins.replaceStrings
    (builtins.attrNames substitutions)
    (builtins.attrValues substitutions)
    (builtins.readFile ./config/hypr/hyprland.lua);
in pkgs.writeText1asdasd "hyprland.lua" output
