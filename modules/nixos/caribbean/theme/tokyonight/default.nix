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
  cfg = config.caribbean.theme.tokyonight;
in {
  options.caribbean.theme.tokyonight = {
    enable = mkBoolOpt false "Enable Tokyo Night theme";
  };

  config = mkIf cfg.enable {
    caribbean.theme.enable = true;

    stylix = {
      polarity = "dark";

      image = ./../wallpapers/etc/FF7R-Ending.png;

      base16Scheme =
        "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";
    };
  };
}
