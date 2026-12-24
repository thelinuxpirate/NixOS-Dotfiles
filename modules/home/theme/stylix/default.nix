{
  lib,
  osConfig,
  ...
}:

with lib;

{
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
  };
}
