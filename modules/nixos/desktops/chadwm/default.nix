{
  config,
  lib,
  inputs,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.desktops.chadwm;
in {
  imports = [ inputs.chadwm.nixosModules.default ];

  options.desktops.chadwm = {
    enable = mkBoolOpt false "Enable ChadWM (X11)";
    picom  = mkBoolOpt true "Enable Picom compositor";
  };

  config = mkIf cfg.enable {
    chadwm = {
      enable = true;
      enableDmenu = true;
      compositor = cfg.picom;
    };

    services.displayManager.defaultSession = "none+chadwm";
  };
}
