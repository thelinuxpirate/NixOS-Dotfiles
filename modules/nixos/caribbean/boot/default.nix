# TODO: add GRUB?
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
  cfg = config.caribbean.boot;
in {
  options.caribbean.boot = {
    plymouth = {
      enable = mkBoolOpt false "Enable Plymouth boot animation";

      theme = mkOption {
        type = types.enum [
          "dotted"
          "flower"
          "icy"
          "matrix"
        ];

        default     = "flower";
        description = "Plymouth boot animation";
      };
    };
  };

  config = mkIf cfg.plymouth.enable {
    # custom boot animation
    boot = {
      plymouth = {
        enable = true;
        theme  = cfg.plymouth.theme;

        themePackages = [
          (import ../../../../packages/plymouth {
            inherit pkgs;
            name = cfg.plymouth.theme;
          })
        ];
      };

      # quiet boot
      consoleLogLevel = 3;

      # plymouth options
      kernelParams = [
        "quiet"
        "splash"
        "rd.udev.log_level=3"
        "rd.systemd.show_status=auto"
        "plymouth.ignore-serial-consoles"
      ];
    };

    # turn off | use our custom animation
    stylix.targets.plymouth.enable = false;
  };
}
