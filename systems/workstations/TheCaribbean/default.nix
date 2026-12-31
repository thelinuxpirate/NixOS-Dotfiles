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

  # grub
  boot.loader = {
    timeout = 12;
    systemd-boot = disabled;

    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint     = "/boot";
    };

    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";

      # configurationLimit
      useOSProber = false;
      gfxmodeEfi = "1920x1080,auto";

      # custom theme via flake
      theme = inputs.grub-themes.packages.${pkgs.stdenv.hostPlatform.system}.hyperfluent;

      # boot the newest NixOS gen
      extraConfig = ''set default="0>0"'';

      # GRUB layout settings
      extraInstallCommands = ''
        cfg="/boot/grub/grub.cfg"
        tmp="$cfg.caribbean"

        # preserve the original menu if upstream formatting changes
        ${pkgs.gnugrep}/bin/grep -q '^menuentry "NixOS" ' "$cfg" || exit 1
        ${pkgs.gnugrep}/bin/grep -q '^submenu "NixOS - All configurations"' "$cfg" || exit 1

        ${pkgs.gnused}/bin/sed \
          -e '/^menuentry "NixOS" /,/^}/d' \
          -e 's/^submenu "NixOS - All configurations" --class submenu {/submenu "NixOS" --class nixos {/' \
          -e 's/NixOS - Configuration /Generation /g' \
          "$cfg" > "$tmp" || exit 1

        # Windows 10
        ${pkgs.coreutils}/bin/cat >> "$tmp" <<'EOF'

        menuentry "Windows 10" --class windows {
          insmod part_gpt
          insmod fat
          insmod chain
          search --no-floppy --fs-uuid --set=root 3CBB-A70A
          chainloader /EFI/Microsoft/Boot/bootmgfw.efi
        }
        EOF

        # validate before replacing the generated configuration
        ${pkgs.gnugrep}/bin/grep -q '^submenu "NixOS" --class nixos' "$tmp" || exit 1
        ${pkgs.gnugrep}/bin/grep -q '^menuentry "Generation ' "$tmp" || exit 1
        ${pkgs.grub2}/bin/grub-script-check "$tmp" || exit 1

        ${pkgs.coreutils}/bin/mv "$tmp" "$cfg"
      '';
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

      creamlinux = true;
      sober = true;
      pokemmo = true;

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
