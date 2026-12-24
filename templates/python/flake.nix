# more tailored towards data analytics 
{
  description = "Python data science environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      python = pkgs.python3.withPackages (ps: with ps; [
        # data analysis
        numpy
        pandas
        polars

        # visualization
        matplotlib
        seaborn

        # statistics
        scipy
        statsmodels
        scikit-learn

        # spreadsheets
        openpyxl

        # notebooks
        jupyterlab
        ipykernel
      ]);
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          python
          pyright
          ruff
        ];
      };
    };
}
