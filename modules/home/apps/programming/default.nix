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
  cfg = config.apps.programming;

  # dev environment manager
  nixdev = pkgs.writeShellApplication {
    name = "nixdev";

    runtimeInputs = with pkgs; [
      nix
      jq
      coreutils
    ];

    text = builtins.readFile ./nixdev.sh;
  };

  # common R libraries
  rLibraries = with pkgs.rPackages; [
    # data analysis
    ggplot2
    dplyr
    tidyr
    readr
    readxl

    # documents
    knitr
    rmarkdown

    # editor integration
    languageserver
    lintr
    styler
  ];
in {
  options.apps.programming = {
    # project management
    direnv = mkBoolOpt false "Enable automatic development environments";

    # R development
    rstudio = mkBoolOpt false "Enable R & RStudio";
  };

  config = {
    programs.direnv = mkIf cfg.direnv {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };

    home.packages = with pkgs; [
      # personal tool
      nixdev

      # direenv tools
      uv
      sqlite
      duckdb
      dbeaver-bin
    ]

    # R && RStudio
    ++ optionals cfg.rstudio [
      (rWrapper.override {
        packages = rLibraries;
      })

      (rstudioWrapper.override {
        packages = rLibraries;
      })

      pandoc
    ];
  };
}
