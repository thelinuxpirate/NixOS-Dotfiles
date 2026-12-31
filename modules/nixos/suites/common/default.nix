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
  cfg = config.suites.common;
in {
  options.suites.common = {
    enable = mkBoolOpt false "Enable common system configuration";
  };

  config = mkIf cfg.enable {
    time.timeZone = "America/Los_Angeles";

    i18n = {
      defaultLocale = "en_US.UTF-8";

      extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };
    };

    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];

        auto-optimise-store = true;
        download-buffer-size = 33554432;
      };
    };  

    nixpkgs.config.allowUnfree = true;

    programs = { 
      # for servers this is needed
      git    = enabled;
      neovim = enabled;

      # nix cli tool
      nh = {
        enable = true;
        flake = "/etc/nixos/";

        # auto garbage collect
        clean = {
          enable = true;
          dates  = "weekly";
          extraArgs = "--keep-since 7d --keep 5 --no-direnv";
        };
      };

      # backup browser
      firefox = enabled;
    };

    xdg.portal = {
      enable = true;

      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config.common.default = [ "gtk" ];
    };

    environment.systemPackages = with pkgs; [
      wget
      curl
      unzip
      zip
      tree
      btop
      ripgrep
      fd
    ];
  };
}
