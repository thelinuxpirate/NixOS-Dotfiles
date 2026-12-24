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
  # prevents compiling CachyOS Kernel
  nix.settings = {
    extra-substituters = [
      "https://cache.lantian.pub/lantian"
    ];

    extra-trusted-public-keys = [
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
    ];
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
    };
  };

  # caribbean config
  caribbean = {
    boot.plymouth = {
      enable = false;
      theme  = "flower";
    };

    utils = enabled;
    audio = enabled;

    graphics = {
      enable = true;
      amd = true;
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
