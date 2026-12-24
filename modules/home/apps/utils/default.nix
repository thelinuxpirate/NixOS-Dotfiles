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
  cfg = config.apps.utils;
in {
  options.apps.utils = {
    enable = mkBoolOpt false "Enable personal utilities";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      # utils
      bat
      eza
      jq
      onefetch

      # media
      vlc

      # file management
      nemo-with-extensions
      file-roller
      zip
      unzip
      p7zip
      unrar
      ffmpegthumbnailer
      poppler-utils
      meld
      trash-cli
      rsync

      # term utils
      duf
      dua
      glances
      pv

      # x11 utils
      xdotool

      # nixos-export 
      (callPackage ../../../../packages/nixos-export {})
    ];

    services = {
      # removeable drives
      udiskie = {
        enable = true;
        automount = true;
        notify = true;
        tray = "auto"; # disable?
      };
    };
    
    programs = {
      # pdf viewer
      zathura = {
        enable = true;

        options = {
          adjust-open = "best-fit";
          scroll-step = 50;
          zoom-step = 10;
          selection-clipboard = "clipboard";
          window-title-basename = true;
          page-padding = 5;
        };
      };

      # default video player
      mpv = {
        enable = true;

        config = {
          # video
          vo = "gpu-next";
          hwdec = "auto-safe";
          keep-open = "yes";

          # audio
          volume = 80;
          volume-max = 130;

          # playback
          save-position-on-quit = "yes";

          # window
          border = "no";
          autofit-larger = "90%x90%";

          screenshot-format = "png";
          screenshot-directory = "~/Pictures/Screenshots";
        };
      };

      # image viewer
      imv = {
        enable = true;

        settings = {
          options = {
            background = config.lib.stylix.colors.base00;
            scaling_mode = "full";
            fullscreen = false;
          };
        };
      };
    };

    # default apps
    xdg.mimeApps.defaultApplications = {
      # nemo default file manager
      "inode/directory" = [ "nemo.desktop" ];
      "application/x-gnome-saved-search" = [ "nemo.desktop" ];

      "application/pdf"  = [ "org.pwmt.zathura.desktop" ];
      "video/mp4"        = [ "mpv.desktop" ];
      "video/x-matroska" = [ "mpv.desktop" ];
      "video/webm"       = [ "mpv.desktop" ];
      "video/quicktime"  = [ "mpv.desktop" ];
      "video/x-msvideo"  = [ "mpv.desktop" ];

      "audio/mpeg"  = [ "mpv.desktop" ];
      "audio/flac"  = [ "mpv.desktop" ];
      "audio/ogg"   = [ "mpv.desktop" ];
      "audio/x-wav" = [ "mpv.desktop" ];

      "image/png" = [ "imv.desktop" ];
      "image/jpeg" = [ "imv.desktop" ];
      "image/webp" = [ "imv.desktop" ];
      "image/gif" = [ "imv.desktop" ];
      "image/bmp" = [ "imv.desktop" ];
      "image/tiff" = [ "imv.desktop" ];
    };

    # nemo settings
    dconf.settings = {
      # default term
      "org/cinnamon/desktop/applications/terminal" = {
        exec = "alacritty";
        exec-arg = "-e";
      };

      # file manager
      "org/nemo/preferences" = {
        default-folder-viewer = "compact-view";
        show-hidden-files = true;
        show-image-thumbnails = "local-only";
        click-policy = "double";
        confirm-trash = true;
      };

      # window preferences
      "org/nemo/window-state" = {
        start-with-sidebar = true;
        start-with-toolbar = true;
        start-with-status-bar = true;
      };
    };

    # theming for apps
    stylix.targets = {
      qt = enabled;
      zathura = enabled;
    };
  };
}
