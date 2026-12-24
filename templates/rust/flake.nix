# TODO: look into rust-overlay
{
  description = "Rust dev environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        nativeBuildInputs = with pkgs; [
          rustc
          cargo
          rust-analyzer
          rustfmt
          clippy
          pkg-config
        ];

        buildInputs = with pkgs; [
          openssl
        ];
      };
    };
}
