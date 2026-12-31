{
  lib,
  osConfig,
  ...
}:

with lib;

let
  polarity = osConfig.stylix.polarity;
in {
  config = mkIf osConfig.caribbean.theme.enable {
    stylix = {
      autoEnable = false;

      targets = {
        # desktop ui
        gtk.enable = true;
        qt.enable = true;
        x11.enable = true;

        # apps
        rofi = {
          enable = true;
          alternatePattern = false;
        };

        dunst.enable = true;
      };
    };

    # follow system appearance
    dconf.settings."org/gnome/desktop/interface" = {
      color-scheme =
        if polarity == "dark" then "prefer-dark"
        else if polarity == "light" then "prefer-light"
        else "default";
    };
  };
}
