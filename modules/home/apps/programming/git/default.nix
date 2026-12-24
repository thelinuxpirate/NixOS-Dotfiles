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
  cfg = config.apps.programming.git;
in {
  options.apps.programming.git = {
    enable = mkBoolOpt false "Enable Git configuration";
  };

  config = mkIf cfg.enable {
    programs.git = {
      enable = true;

      settings = {
        user = {
          name = "thelinuxpirate";
          email = "dim7.42407@gmail.com";
        };

        init.defaultBranch = "main";

        alias = {
          st = "status";
          co = "checkout";
          br = "branch";
          ci = "commit";
          lg = "log --oneline --graph --decorate";
        };

        color.ui = "auto";
      };
    };

    
    programs = {
      # terminal Git interface
      gitui = enabled;

      # GitHub CLI
      gh = {
        enable = true;
        gitCredentialHelper = enabled;
      };

      # syntax-aware Git diffs
      difftastic = {
        enable = true;
        git = enabled;
      };
    };
  };
}
