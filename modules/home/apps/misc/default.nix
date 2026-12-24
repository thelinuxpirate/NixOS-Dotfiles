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
  cfg = config.apps.misc;
in {
  options.apps.misc = {
    enable = mkBoolOpt false "Enable misc apps";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      # creativity
      gimp
      kdePackages.kdenlive
    ];
  };
}
