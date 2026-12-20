{ pkgs }:
let
  adi1090x-rofi = pkgs.fetchFromGitHub {
    owner = "adi1090x";
    repo = "rofi";
    rev = "512a585fff6da5b2a90e5948059b062516ddb2e7";              # pin to a commit sha for reproducibility (see earlier note re: fetchFromGitHub)
    sha256 = "sha256-iUX0Quae06tGd7gDgXZo1B3KYgPHU+ADPBrowHlv02A="; # placeholder — nix will give you the real hash on first build
  };

  # ---- Pick your styles here ----
  rofiLauncher  = { type = "type-1"; style = "style-4"; };  # what you asked for
  rofiPowermenu = { type = "type-2"; style = "style-8"; };
  rofiApplet    = { type = "type-5"; style = "style-2"; }; # "type" here = WHICH applet, not a look

  output = pkgs.runCommand "adi1090x-rofi-config" { } ''
    mkdir -p $out
    cp -r ${adi1090x-rofi}/files/* $out/
    chmod -R u+w $out
  
    # Launchers: style is a plain variable inside launcher.sh
    sed -i "s/^theme=.*/theme='${rofiLauncher.style}'/" \
      $out/launchers/${rofiLauncher.type}/launcher.sh
  
    # Powermenu: same pattern inside powermenu.sh
    sed -i "s/^theme=.*/theme='${rofiPowermenu.style}'/" \
      $out/powermenu/${rofiPowermenu.type}/powermenu.sh
  
    # Applets: type + style both live in shared/theme.bash
    sed -i \
      -e "s|^type=.*|type=\"\$HOME/.config/rofi/applets/${rofiApplet.type}\"|" \
      -e "s/^style=.*/style='${rofiApplet.style}.rasi'/" \
      $out/applets/shared/theme.bash
  
  
    # Force icons on for whichever launcher style we're actually using
    sed -i "s/show-icons:\s*false;/show-icons: true;/" \
      $out/launchers/${rofiLauncher.type}/${rofiLauncher.style}.rasi
  
    ln -s $out/launchers/current $out/launchers/${rofiLauncher.type}
    ln -s $out/powermenu/current $out/powermenu/${rofiPowermenu.type}
  '';
in output
