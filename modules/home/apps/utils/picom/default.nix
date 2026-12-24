{
  config,
  lib,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.apps.utils.picom;
in {
  options.apps.utils.picom = {
    enable = mkBoolOpt false "Enable Picom configuration";
  };

  config = mkIf cfg.enable {
    xdg.configFile."picom".source = mkDotfile config "picom";
  };
}
