{
  config,
  lib,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.caribbean.theme.everblush;
in {
  options.caribbean.theme.everblush = {
    enable = mkBoolOpt false "Enable Everblush theme";
  };

  config = mkIf cfg.enable {
    caribbean.theme.enable = true;

    stylix = {
      polarity = "dark";

      image = ./../wallpapers/trong-setup/fantasy-city.jpg;

      base16Scheme = ./everblush.yaml;
    };
  };
}
