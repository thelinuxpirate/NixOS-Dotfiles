{
  config,
  lib,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.apps.utils.rofi;
  inherit (config.lib.formats.rasi) mkLiteral;
in {
  options.apps.utils.rofi = {
    enable = mkBoolOpt false "Enable Rofi application launcher";
  };

  config = mkIf cfg.enable {
    programs.rofi = {
      enable = true;

      settings = {
        # Launcher
        modes = "drun,run,window";
        show-icons = true;
        terminal = "alacritty";

        # Behaviour
        matching = "fuzzy";
        sort = true;
        sorting-method = "fzf";
        case-sensitive = false;
        cycle = true;

        # Display
        display-drun = "Applications";
        display-run = "Run";
        display-window = "Windows";

        drun-display-format = "{name}";
      };

      theme = {
        # Main window
        window = {
          width = mkLiteral "550px";
          location = mkLiteral "center";
          anchor = mkLiteral "center";

          border = mkLiteral "2px";
          border-radius = mkLiteral "16px";
          padding = mkLiteral "18px";
        };

        # Layout
        mainbox = {
          spacing = mkLiteral "14px";

          children = map mkLiteral [
            "inputbar"
            "listview"
          ];
        };

        # Search bar
        inputbar = {
          padding = mkLiteral "10px";
          spacing = mkLiteral "10px";
          border-radius = mkLiteral "10px";

          children = map mkLiteral [
            "prompt"
            "entry"
          ];
        };

        entry = {
          placeholder = "Search...";
        };

        # Application list
        listview = {
          lines = 8;
          columns = 1;
          fixed-height = true;
          scrollbar = false;

          border = mkLiteral "0px";
          spacing = mkLiteral "4px";
        };

        # Individual applications
        element = {
          padding = mkLiteral "9px";
          spacing = mkLiteral "12px";
          border-radius = mkLiteral "8px";
        };

        element-icon = {
          size = mkLiteral "26px";
        };

        element-text = {
          vertical-align = mkLiteral "0.5";
        };
      };
    };
  };
}
