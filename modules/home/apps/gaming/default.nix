{
  config,
  lib,
  pkgs,
  inputs,
  caribbean,
  osConfig,
  ...
}:

with lib;
with caribbean;

let
  cfg    = config.apps.gaming;
  gaming = osConfig.suites.gaming;

  gamingPkgs =
    inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system};
in {
  options.apps.gaming = {
    enable = mkBoolOpt false "Enable personal gaming applications";

    # launchers
    lutris = mkBoolOpt false "Enable Lutris";
    bottles = mkBoolOpt false "Enable Bottles";
    osu = {
      enable = mkBoolOpt false "Enable osu!";
      lazer = mkBoolOpt false "Use osu! lazer instead of stable";
    };

    minecraft = {
      enable = mkBoolOpt false "Enable Minecraft";

      prism = mkBoolOpt true "Enable Prism Launcher";
      lunar = mkBoolOpt false "Enable Lunar Client";
    };

    emulation = {
      enable = mkBoolOpt false "Enable emulation";

      # Nintendo
      dolphin = mkBoolOpt false "GameCube & Wii";
      cemu    = mkBoolOpt false "Wii U";
      rmg     = mkBoolOpt false "Nintendo 64";
      desmume = mkBoolOpt false "Nintendo DS";
      azahar  = mkBoolOpt false "Nintendo 3DS";
      snes9x  = mkBoolOpt false "Super Nintendo";
      vbam    = mkBoolOpt false "Game Boy Advance";

      # PlayStation
      pcsx2 = mkBoolOpt false "PlayStation 2";
      rpcs3 = mkBoolOpt false "PlayStation 3";

      # TODO: Slippi | standalone flake
      # TODO: Nintendo Switch
    };
  };

  config = mkIf cfg.enable {
    programs = {
      lutris.enable = cfg.lutris;

      prismlauncher.enable =
        cfg.minecraft.enable && cfg.minecraft.prism;

      # performance overlay
      mangohud = mkIf (gaming.enable && gaming.mangohud) {
        enable = true;
	enableSessionWide = false;

	settings = {
          # appearance
	  position = "top-left";
	  round_corners = 8;

	  # gpu
	  gpu_stats = true;
	  gpu_temp  = true;
	  gpu_power = true;
	  vram      = true;

	  # cpu
	  cpu_stats = true;
	  cpu_temp  = true;
	  ram       = true;

	  # performance
	  fps          = true;
	  frametime    = true;
	  frame_timing = true;

          # runtime
	  wine = true;
	  gamemode = true;

	  # controls
	  toggle_hud = "Shift_R+F12";
	};
      };
    };

    stylix.targets = {
      mangohud.enable = 
        gaming.enable && gaming.mangohud;
    };

    home.packages =
      # windows application management
      optional cfg.bottles pkgs.bottles

      # osu!
      ++ optional cfg.osu.enable (
        if cfg.osu.lazer
        then gamingPkgs.osu-lazer-bin
        else gamingPkgs.osu-stable
      )

      # minecraft
      ++ optional
        (cfg.minecraft.enable && cfg.minecraft.lunar)
        pkgs.lunar-client

      # emulation
      ++ optionals cfg.emulation.enable (
        with cfg.emulation;

        # Nintendo
        optional dolphin pkgs.dolphin-emu
        ++ optional cemu pkgs.cemu
        ++ optional rmg pkgs.rmg
        ++ optional desmume pkgs.desmume
        ++ optional azahar pkgs.azahar
        ++ optional snes9x pkgs.snes9x-gtk
        ++ optional vbam pkgs.vbam

        # PlayStation
        ++ optional pcsx2 pkgs.pcsx2
        ++ optional rpcs3 pkgs.rpcs3
      );
  };
}
