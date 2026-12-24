# TheCaribbean - Main Workstation
{
  config,
  lib,
  pkgs,
  inputs,
  caribbean,
  ...
}:

with caribbean;

{
  imports = [ ./hardware.nix ];

  # (TODO: switch to grub)
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 5;
      };

      efi.canTouchEfiVariables = true;
    };
  };

  # enable user & system suites
  users.trong = enabled;
  suites = {
    common = enabled;
    gaming = {
      enable = true;
      platformOptimizations = true;

      proton = {
        cachyos = true;
        ge      = true;
      };

      sober = true;

      modding = {
        hedge = true;
        materiaforge = true;
      };
    };
  };

  # caribbean config
  caribbean = {
    boot = {
      # use CachyOS kernel instead of NixOSs default
      cachyos = true;

      # animation at boot
      plymouth = {
        enable = false;
        theme  = "flower";
      };
    };

    utils = enabled;
    audio = enabled;

    graphics = {
      enable = true;
      amd = true;
      lact = true;
    };

    theme = {
      tokyonight = disabled;
      everblush = enabled;
      dracula = disabled;
    };
  };

  # window managers/desktop environments
  desktops = {
    sddm = {
      enable = true;
      preset = "default";

      profileIcons = {
        trong = ../../../assets/profiles/trong-alt.jpg;
      };
    };

    gnome = {
      enable = false;
      gdm = false;
    }; 

    chadwm = {
      enable = true;
      picom  = true;
    };
  };

  # disables screenblanking on this workstation \
  # sometimes controllers arent picked up as activity
  services.xserver.displayManager.sessionCommands = ''
    ${pkgs.xset}/bin/xset s off
    ${pkgs.xset}/bin/xset s noblank
    ${pkgs.xset}/bin/xset -dpms
  '';

  # NixOS version at first installation | DO NOT CHANGE STRING 
  system.stateVersion = "26.11";
}
