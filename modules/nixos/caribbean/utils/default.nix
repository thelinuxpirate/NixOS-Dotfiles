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
  cfg = config.caribbean.utils;
in {
  options.caribbean.utils = {
    enable = mkBoolOpt false "Enable Caribbean workstation utilities";
  };

  config = mkIf cfg.enable {
    networking.networkmanager = {
      enable = true;
      wifi.powersave = false;
      # TODO: add EduRoam code?
    };

    # enabled = macro for: services.printing.enable = true; \
    # authentication
    security.polkit = enabled;
    services = {
      printing = enabled;
      blueman  = enabled;
      gvfs     = enabled; # keep?
      udisks2  = enabled; # keep?

      xserver = {
        xkb = {
          layout = "us";
          variant = "";
        };
      };
    };

    # desktop app preferences
    programs = {
      dconf = enabled;

      appimage = {
        enable = true;
        binfmt = true;

        # for some appimages
        package = pkgs.appimage-run.override {
          extraPkgs = pkgs: with pkgs; [
            libxshmfence # hyperbeam
          ];
        };
      };
    };

    # system utilities
    environment.systemPackages = with pkgs; [
      # hardware info
      fastfetch
      pciutils
      usbutils
      dmidecode
      smartmontools
      hwinfo
      ethtool

      # nix dev
      nixfmt
      nil
      nixd

      # desktop utils
      ddcutil
      file-roller
      brightnessctl
    ];
  };
}
