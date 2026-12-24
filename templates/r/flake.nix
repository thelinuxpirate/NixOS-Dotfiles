# integrated with RStudio | when programming manually launch 'rstudio' \
# from your devShell
{
  description = "R computing environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      libraries = with pkgs.rPackages; [
        # data analysis
        ggplot2
        dplyr
        tidyr
        readr
        readxl

        # statistical tools
        broom
        lubridate

        # database support
        DBI
        RSQLite

        # documents
        knitr
        rmarkdown

        # editor integration
        languageserver
        lintr
        styler
      ];
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          (rWrapper.override {
            packages = libraries;
          })

          (rstudioWrapper.override {
            packages = libraries;
          })

          pandoc
        ];
      };
    };
}
