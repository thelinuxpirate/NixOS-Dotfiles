# TODO: modify to read different fonts via directories
# Wallpaper management here? Interferes with ChadWM?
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
  cfg = config.caribbean.theme;
in {
  options.caribbean.theme = {
    enable = mkBoolOpt false "Enable Caribbean theming";
  };

  config = mkIf cfg.enable {
    stylix = {
      enable = true;
      autoEnable = false;

      # wallpaper
      imageScalingMode = "fill";

      targets = {
        feh = enabled;
      };

      # cursor
      cursor = {
        package = pkgs.numix-cursor-theme;
        name = "Numix-Cursor-Light";
        size = 20;
      };

      # icons | TODO: rework?
      icons = {
        enable = true;
        package = pkgs.papirus-icon-theme;
        dark = "Papirus-Dark";
        light = "Papirus-Light";
      };

      # fonts | TODO: tie to a variable so you can plug in \
      # multiple or list options via comment
      fonts = {
        monospace = {
          package = pkgs.comic-mono;
          name = "Comic Mono";
        };

        sansSerif = {
          package = pkgs.noto-fonts;
          name = "Noto Sans";
        };

        serif = {
          package = pkgs.noto-fonts;
          name = "Noto Serif";
        };

        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };

        sizes = {
          applications = 11;
          desktop = 11;
          popups = 11;
          terminal = 13;
        };
      };
    };

    # Additional system fonts
    fonts = {
      fontDir.enable = true;

      packages = with pkgs; [
        font-awesome
        nerd-fonts.jetbrains-mono
        nerd-fonts.noto
        minecraftia
      ];
    };

    environment.systemPackages = with pkgs; [
      font-manager
    ];
  };
}
