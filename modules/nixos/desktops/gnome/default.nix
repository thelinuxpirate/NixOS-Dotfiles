# temporary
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
  cfg = config.desktops.gnome;
in {
  options.desktops.gnome = {
    enable = mkBoolOpt false "Enable GNOME desktop";

    gdm = mkBoolOpt true "Enable GNOME Display Manager";
  };

  config = mkIf cfg.enable {
    services = {
      desktopManager.gnome = enabled;

      displayManager.gdm.enable = cfg.gdm;
    };
  };
}
