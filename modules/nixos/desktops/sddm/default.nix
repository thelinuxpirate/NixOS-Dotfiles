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
  cfg    = config.desktops.sddm;
  cursor = config.stylix.cursor;
in {
  imports = [ inputs.silentSDDM.nixosModules.default ];

  options.desktops.sddm = {
    enable = mkBoolOpt false "Enable SDDM";

    preset = mkOption {
      type = types.str;
      default = "default";
      description = "SilentSDDM theme preset";
    };

    profileIcons = mkOption {
      type = types.attrsOf types.path;
      default = {};
      description = "SDDM user profile pictures";
    };
  };

  config = mkIf cfg.enable {
    programs.silentSDDM = {
      enable = true;
      theme = cfg.preset;

      profileIcons = cfg.profileIcons;

      # TODO: set 'true' if Wayland
      wayland.enable = false;
    };

    services.displayManager.sddm.settings = {
      Theme = {
        CursorTheme = cursor.name;
        CursorSize  = cursor.size;
      };

      Users = {
        RememberLastUser = true;
        RememberLastSession = true;
      };
    };
  };
}
