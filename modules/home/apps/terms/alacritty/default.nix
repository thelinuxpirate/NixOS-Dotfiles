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
  cfg = config.apps.terms.alacritty;
in {
  options.apps.terms.alacritty = {
    enable = mkBoolOpt false "Enable Alacritty";
  };

  config = mkIf cfg.enable {
    home = {
      packages = [ pkgs.alacritty ];
      sessionVariables.TERMINAL = "alacritty";
    };

    xdg.configFile."alacritty".source = mkDotfile config "alacritty";
  };
}
