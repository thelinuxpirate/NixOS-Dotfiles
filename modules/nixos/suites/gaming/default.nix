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
  cfg = config.suites.gaming;

  protonPkgs =
    inputs.nix-proton.packages.${pkgs.stdenv.hostPlatform.system};

  flatpakEnabled = cfg.sober || cfg.modding.hedge;

  materiaforge = pkgs.callPackage ../../../../packages/materiaforge {};
in {
  imports = [ inputs.nix-gaming.nixosModules.platformOptimizations ];

  options.suites.gaming = {
    enable    = mkBoolOpt false "Enable gaming support";
    steam     = mkBoolOpt true "Enable Steam";
    gamemode  = mkBoolOpt true "Enable GameMode";
    gamescope = mkBoolOpt true "Enable Gamescope";
    mangohud  = mkBoolOpt true "Enable MangoHud";

    platformOptimizations =
      mkBoolOpt false "Enable SteamOS platform optimizations";

    proton = {
      cachyos = mkBoolOpt true "Enable CachyOS-Proton";
      ge      = mkBoolOpt true "Enable GE-Proton";
    };

    sober = mkBoolOpt false "Enable Sober (Roblox Launcher)";

    modding = {
      hedge        = mkBoolOpt false "Enable Hedge Mod Manager";
      materiaforge = mkBoolOpt false "Enable MateriaForge (FF7 Mod Manager)";
    };

    controllers = {
      enable   = mkBoolOpt true "Enable controller support";
      xinput   = mkBoolOpt true "Enable 'Xbox' & XInput controllers";
      gamecube = mkBoolOpt true "Enable GameCube adapter support";
    };
  };

  config = mkIf cfg.enable {
    # gaming binary cache
    nix.settings = {
      substituters = [
        "https://nix-gaming.cachix.org"
      ];

      trusted-public-keys = [
        "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
      ];
    };

    programs = {
      steam = mkIf cfg.steam {
        enable = true;
        protontricks.enable = true;

        platformOptimizations.enable =
          cfg.platformOptimizations;

        extraCompatPackages =
          optional cfg.proton.cachyos
            protonPkgs.proton-cachyos-bin-x86-64-v3-latest
          ++ optional cfg.proton.ge
            pkgs.proton-ge-bin;

        extraPackages =
          optional cfg.mangohud pkgs.mangohud;
      };

      # performance
      gamemode.enable = cfg.gamemode;

      # gamescope
      gamescope.enable = cfg.gamescope;
    };

    # enables controllers to be recognized
    boot.kernelModules = 
      optional (cfg.controllers.enable && cfg.controllers.xinput)
        "xpad";
    
    services = {
      udev.packages =
        optional (cfg.controllers.enable && cfg.controllers.gamecube)
        pkgs.dolphin-emu;

      flatpak = mkIf flatpakEnabled {
        enable = true;

        packages = 
          optional cfg.sober
            "org.vinegarhq.Sober"
          ++ optional cfg.modding.hedge
            "io.github.hedge_dev.hedgemodmanager";
      };
    };

    xdg.portal = mkIf flatpakEnabled {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config.common.default = [ "gtk" ];
    };

    environment.systemPackages = with pkgs;
      optional cfg.mangohud pkgs.mangohud
      ++ optional cfg.modding.materiaforge materiaforge
      ++ optionals cfg.controllers.enable [
        evtest
        usbutils
      ];
  };
}
