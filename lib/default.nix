{ inputs }:

let
  lib = inputs.nixpkgs.lib;

  caribbean =
    (import ./options.nix {
      inherit lib;
    })
    // (import ./modules.nix {
      inherit lib;
    })
    // (import ./systems.nix {
      inherit inputs lib caribbean;
    })
    // (import ./homes.nix {
      inherit inputs lib caribbean;
    });
in
  caribbean
