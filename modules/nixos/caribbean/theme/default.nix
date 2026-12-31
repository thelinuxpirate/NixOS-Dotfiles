# TODO: modify to read different fonts via directories
# Wallpaper management here? Interferes with ChadWM?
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
  cfg = config.caribbean.theme;
in {
  options.caribbean.theme = {
    enable = mkBoolOpt false "Enable Caribbean theming";
  };

  config = mkIf cfg.enable {
    stylix = {
      enable = true;
      autoEnable = false;
      polarity = "dark";

      # wallpaper
      imageScalingMode = "fill";

      targets = {
        grub = {
          enable = false;
          useWallpaper = true;
        };

        feh = enabled;
      };

      # cursor
      cursor = {
        name = "McMojave-cursors";
        size = 24;

        package = pkgs.runCommand "mcmojave-cursors" {} ''
          mkdir -p "$out/share/icons"
          cp -r "${inputs.mcmojave-cursors}/dist" "$out/share/icons/McMojave-cursors"
        '';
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

    # additional fonts
    fonts = {
      fontDir.enable = true;

      packages = with pkgs; [
        # icons/nerd fonts
        font-awesome
        nerd-fonts.fira-code
        nerd-fonts.jetbrains-mono
        nerd-fonts.noto
        nerd-fonts.meslo-lg
        nerd-fonts.symbols-only

        # international char support
        noto-fonts-cjk-sans
        noto-fonts-cjk-serif

        # misc
        liberation_ttf
        dejavu_fonts
        minecraftia
      ];
    };

    environment.systemPackages = with pkgs; [
      font-manager
    ];
  };
}
