{
  config,
  lib,
  pkgs,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.apps.utils.dunst;
in {
  options.apps.utils.dunst = {
    enable = mkBoolOpt false "Enable Dunst notification daemon";
  };

  config = mkIf cfg.enable {
    home.packages = [ pkgs.libnotify ];

    services.dunst = {
      enable = true;

      settings = {
        global = {
          # Position
          origin = "top-right";
          offset = "(15, 15)";
          width = 350;
          height = 150;

          # Appearance
          frame_width = 2;
          corner_radius = 8;
          padding = 12;
          horizontal_padding = 12;
          gap_size = 8;

          # Icons
          icon_position = "left";
          max_icon_size = 48;

	  enable_recursive_icon_lookup = true;
	  icon_theme = config.services.dunst.iconTheme.name;
	  icon_path = lib.mkForce "";

          # Behaviour
          notification_limit = 5;
          history_length = 50;
          sort = true;
          word_wrap = true;

          # Mouse bindings
          mouse_left_click = "close_current";
          mouse_middle_click = "do_action";
          mouse_right_click = "close_all";
        };

        urgency_low = {
          timeout = 4;
        };

        urgency_normal = {
          timeout = 6;
        };

        urgency_critical = {
          timeout = 0;
        };
      };
    };
  };
}
