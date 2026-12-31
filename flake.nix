{
  description = "TRONG's NixOS Configuration";

  # binaries so you dont have to compile CachyOS kernel
  nixConfig = {
    extra-substituters = [
      "https://cache.lantian.pub/lantian"
    ];

    extra-trusted-public-keys = [
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # CachyOS kernel | NOTE: you can swap to eca kernel for Anti-Cheat games
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    # user flexibility
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # GRUB bootloader theme
    grub-themes = {
      url = "github:jeslie0/nixos-grub-themes";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # theming
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # cursor theme
    mcmojave-cursors = {
      url = "github:vinceliuice/McMojave-cursors";
      flake = false;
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

    # my preferred web browser 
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

    # dlc manager 
    creamlinux = {
      url = "github:Novattz/creamlinux-installer";
      flake = false;
    };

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
