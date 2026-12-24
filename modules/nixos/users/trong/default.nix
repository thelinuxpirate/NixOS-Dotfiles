{
  config,
  lib,
  pkgs,
  caribbean,
  hostname,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.users.trong;
in {
  options.users.trong = {
    enable      = mkBoolOpt false "Enable my personal user account";
    admin       = mkBoolOpt true "Give admin privileges";
    homeManager = mkBoolOpt true "Enable Home Manager";
  };

  config = mkIf cfg.enable {
    programs.zsh = enabled;

    users.users.trong = {
      isNormalUser = true;
      description = "Trong Trello";

      shell = pkgs.zsh;

      extraGroups = [
        "networkmanager"
      ] ++ optional cfg.admin "wheel";
    };

    security.doas = {
      enable = true;
      extraRules = optional cfg.admin { 
        {
          # allows only trong user for nopass (security preference)
          users = [ "trong" ];
          noPass = true;
        }
      };
    };

    home-manager = {
      users.trong = mkIf cfg.homeManager (
        mkHome {
          username = "trong";
          inherit hostname;
        }
      );
      backupFileExtension = "backup";
    };
  };
}
