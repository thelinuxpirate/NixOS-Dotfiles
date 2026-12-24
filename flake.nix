{
  description = "TRONG's NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # CachyOS kernel | TODO: eca (epic games kernel?)
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    # user flexibility
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # theming
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # display manager theme
    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ChadWM
    chadwm = {
      url = "github:thelinuxpirate/ChadWM/nixpkg";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # DOOM emacs
    doom-emacs = {
      url = "github:marienz/nix-doom-emacs-unstraightened";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # NvChad
    nix4nvchad = {
      url = "github:nix-community/nix4nvchad";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # zen-browser doesnt have a nixpkg
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs.home-manager.follows = "home-manager";
    };

    # spotify/spicetify
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # gaming-related
    nix-gaming.url = "github:fufexan/nix-gaming";
    nix-proton.url = "github:eth-p/nix-proton";

    # flatpaks
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = inputs@{ self, nixpkgs, ... }:
    let
      caribbean = import ./lib {
        inherit inputs;
      };
    in {
      # custom library
      lib = caribbean;

      # the NixOS systems
      nixosConfigurations = with caribbean; {
        # workstations | NOTE: workstation title = setting hostname
        TheCaribbean = mkWorkstation "TheCaribbean";
        # ThePirateShip = mkWorkstation "ThePirateShip";

        # servers
        # ThePirateBay = mkServer "ThePirateBay";
      };

      # programming templates
      templates = import ./templates {
        inherit (nixpkgs) lib;
      };
    };
}
