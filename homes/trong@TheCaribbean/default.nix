# home-manager config for user 'trong'
{
  config,
  lib,
  pkgs,
  inputs,
  caribbean,
  hostname,
  ...
}:

with caribbean;

{
  # home-manager
  programs.home-manager = enabled;

  # env vars | TODO
  home.sessionVariables = { };

  # shell
  shells = {
    zsh = {
      enable = true;
      krabby = true;
    };

    starship = enabled;
  };

  # user settings 
  xdg = {
    userDirs = {
      enable = true;
      createDirectories = true;
    };

    # use default apps definied in apps.utils
    mimeApps.enable = true;
  };

  # app settings
  apps = {
    utils = {
      enable = true;

      picom = enabled;
      rofi = enabled;
      dunst = enabled;
    };

    terms = {
      alacritty = enabled;
      tmux = disabled;
    };

    browsers.zen = enabled;

    programming = {
      git = enabled;

      emacs = {
        enable = true;
        daemon = true;
        fontSize = 15;
        modelineHeight = 27;
      };

      nvchad = enabled;

      direnv  = true;
      rstudio = true;
    };

    media = {
      spotify = enabled;
      discord = {
        enable = true;

        equibop = true;

        # alternative media apps
        root = true;
        hyperbeam = true;

        official = false;
      };

      obs = enabled;
    };

    misc = enabled;

    gaming = {
      enable = true;

      lutris = true;
      bottles = true;

      osu = {
        enable = true;
        lazer = true;
      };

      minecraft = {
        enable = true;
        prism = true;
        lunar = false;
      };

      emulation = {
        enable = true;
      
        # Nintendo
        dolphin = true;
        cemu = true;
        rmg = false;
        desmume = false;
        azahar = false;
        snes9x = false;
        vbam = false;

        # Playstation
        pcsx2 = false;
        rpcs3 = false;
      };
    };
  };

  # home-manager state version | DONT EDIT, this was the version the \
  # config was programmed
  home.stateVersion = "26.11";
}
