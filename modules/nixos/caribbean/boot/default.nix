# TODO: add GRUB?
{
  config,
  lib,
  pkgs,
  inputs,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.caribbean.boot;

  kernels =
    inputs.nix-cachyos-kernel.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in {
  options.caribbean.boot = {
    cachyos = mkBoolOpt false "Enable CachyOS LTS kernel";

    plymouth = {
      enable = mkBoolOpt false "Enable Plymouth boot animation";

      theme = mkOption {
        type = types.enum [
          "dotted"
          "flower"
          "icy"
          "matrix"
        ];

        default = "flower";
        description = "Plymouth boot animation";
      };
    };
  };

  config = mkMerge [
    (mkIf cfg.cachyos {
      boot.kernelPackages =
        kernels.linuxPackages-cachyos-lts-lto-x86_64-v3;

      nix.settings = {
        extra-substituters = [
          "https://cache.lantian.pub/lantian"
        ];

        extra-trusted-public-keys = [
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
        ];
      };
    })

    (mkIf cfg.plymouth.enable {
      boot = {
        plymouth = {
          enable = true;
          theme = cfg.plymouth.theme;

          themePackages = [
            (import ../../../../packages/plymouth {
              inherit pkgs;
              name = cfg.plymouth.theme;
            })
          ];
        };

        consoleLogLevel = 3;

        kernelParams = [
          "quiet"
          "splash"
          "rd.udev.log_level=3"
          "rd.systemd.show_status=auto"
          "plymouth.ignore-serial-consoles"
        ];
      };

      stylix.targets.plymouth.enable = false;
    })
  ];
}
