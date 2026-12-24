{
  inputs,
  lib,
  caribbean,
  ...
}:

rec {
  # generic system constructor
  mkSystem = {
    hostname,
    category,
    system ? "x86_64-linux",
  }:
    lib.nixosSystem {
      inherit system;

      specialArgs = {
        inherit inputs caribbean hostname;
      };

      modules = [
        # host config
        (../systems + "/${category}/${hostname}")

        # automatically reads hostname
        {
          networking.hostName = lib.mkDefault hostname;
        }

        # home-manager
        inputs.home-manager.nixosModules.home-manager

        # Stylix system theming
        inputs.stylix.nixosModules.stylix

        # flatpak support
        inputs.nix-flatpak.nixosModules.nix-flatpak

        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;

            extraSpecialArgs = {
              inherit inputs caribbean hostname;
            };

            # automatically discovers home-manager modules \
	          # & add flake home-manager modules here
            sharedModules = [
              inputs.doom-emacs.homeModule
	            inputs.nix4nvchad.homeManagerModules.default
	            inputs.zen-browser.homeModules.beta
	            inputs.spicetify-nix.homeManagerModules.spicetify
	          ] ++ caribbean.importModules ../modules/home;
          };
        }
      ]
      ++ caribbean.importModules ../modules/nixos;
    };

  # reads workstations
  mkWorkstation = hostname:
    mkSystem {
      inherit hostname;
      category = "workstations";
    };

  # reads servers
  mkServer = hostname:
    mkSystem {
      inherit hostname;
      category = "servers";
    };
}
