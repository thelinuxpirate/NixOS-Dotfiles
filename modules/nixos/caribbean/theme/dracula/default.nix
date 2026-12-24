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
  cfg = config.caribbean.theme.dracula;
in {
  options.caribbean.theme.dracula = {
    enable = mkBoolOpt false "Enable Dracula theme";
  };

  config = mkIf cfg.enable {
    caribbean.theme.enable = true;

    stylix = {
      polarity = "dark";

      image = ./../wallpapers/landscape/2030.png;

      base16Scheme =
        "${pkgs.base16-schemes}/share/themes/dracula.yaml";
    };
  };
}
