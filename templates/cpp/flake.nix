{
  description = "C/C++ dev environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        nativeBuildInputs = with pkgs; [
          # build tools
          cmake
          gnumake
          ninja
          pkg-config

          # development
          clang-tools
          gdb
        ];

        buildInputs = with pkgs; [
          # project libraries
        ];
      };
    };
}
