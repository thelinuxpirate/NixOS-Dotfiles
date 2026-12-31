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
  cfg    = config.desktops.sddm;
  cursor = config.stylix.cursor;
in {
  imports = [ inputs.silentSDDM.nixosModules.default ];

  options.desktops.sddm = {
    enable = mkBoolOpt false "Enable SDDM";

    preset = mkOption {
      type        = types.str;
      default     = "default";
      description = "SilentSDDM theme preset";
    };

    profileIcons = mkOption {
      type        = types.attrsOf types.path;
      default     = {};
      description = "SDDM user profile pictures";
    };
  };

  config = mkIf cfg.enable {
    programs.silentSDDM = {
      enable = true;
      theme  = cfg.preset;

      profileIcons = cfg.profileIcons;

      # TODO: set 'true' if Wayland
      wayland.enable = false;

      settings = {
        "LockScreen.Clock" = {
          format = "hh:mm:ss AP";
        };
      };
    };

    # make the Stylix cursor available
    environment = {
      systemPackages = [ cursor.package ];
      pathsToLink    = [ "/share/icons" ];
    };

    systemd.services.display-manager = {
      path = with pkgs; [
        xsetroot
        xrdb
      ];

      environment = {
        XCURSOR_THEME = cursor.name;
        XCURSOR_SIZE  = toString cursor.size;
        XCURSOR_PATH  =
          "${cursor.package}/share/icons:/run/current-system/sw/share/icons";
      };
    };

    services.displayManager.sddm.settings = {
      General = {
        GreeterEnvironment = mkForce (concatStringsSep "," [
          "QML2_IMPORT_PATH=/run/current-system/sw/share/sddm/themes/silent/components/"
          "QT_IM_MODULE=qtvirtualkeyboard"
          "XCURSOR_THEME=${cursor.name}"
          "XCURSOR_SIZE=${toString cursor.size}"
          "XCURSOR_PATH=${cursor.package}/share/icons:/run/current-system/sw/share/icons"
        ]);
      };

      Theme = {
        CursorTheme = cursor.name;
        CursorSize = cursor.size;
      };

      Users = {
        RememberLastUser = true;
        RememberLastSession = true;
      };
    };    
    
    # apply Stylix cursor before the login screen
    services.xserver.displayManager.setupCommands = mkAfter ''
      export XCURSOR_THEME="${cursor.name}"
      export XCURSOR_SIZE="${toString cursor.size}"
      export XCURSOR_PATH="${cursor.package}/share/icons:/run/current-system/sw/share/icons"

      ${pkgs.xrdb}/bin/xrdb -merge <<EOF
      Xcursor.theme: ${cursor.name}
      Xcursor.size: ${toString cursor.size}
      EOF

      ${pkgs.xsetroot}/bin/xsetroot -cursor_name left_ptr
    '';
  };
}
